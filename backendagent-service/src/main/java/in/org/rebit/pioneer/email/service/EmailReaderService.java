package in.org.rebit.pioneer.email.service;

import in.org.rebit.pioneer.common.util.TextUtil;
import in.org.rebit.pioneer.email.model.IncomingEmail;
import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.search.FlagTerm;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

@Slf4j
@Service
@RequiredArgsConstructor
public class EmailReaderService {

    private final TextUtil textUtil;

    @Value("${app.mail.imap-host}")
    private String imapHost;

    @Value("${app.mail.imap-port}")
    private int imapPort;

    @Value("${app.mail.username}")
    private String username;

    @Value("${app.mail.password}")
    private String password;

    @Value("${app.mail.folder}")
    private String folderName;

    public List<IncomingEmail> readUnreadEmails() {
        log.info("Started reading unread emails from folder: {}", folderName);
        List<IncomingEmail> emails = new ArrayList<>();
        Store store = null;
        Folder folder = null;
        try {
            Properties properties = new Properties();
            properties.put("mail.store.protocol", "imaps");
            properties.put("mail.imaps.host", imapHost);
            properties.put("mail.imaps.port", String.valueOf(imapPort));
            properties.put("mail.imaps.ssl.enable", "true");

            Session session = Session.getInstance(properties);
            store = session.getStore("imaps");
            store.connect(imapHost, username, password);

            folder = store.getFolder(folderName);
            folder.open(Folder.READ_WRITE);

            Message[] messages = folder.search(new FlagTerm(new Flags(Flags.Flag.SEEN), false));
            log.info("Unread email count found: {}", messages.length);

            for (Message message : messages) {
                IncomingEmail email = convertMessage(message);
                emails.add(email);
                message.setFlag(Flags.Flag.SEEN, true);
                log.info("Email marked as seen. messageId={}, subject={}", email.messageId(), email.subject());
            }
        } catch (Exception ex) {
            log.error("Failed to read unread emails", ex);
        } finally {
            closeQuietly(folder, store);
        }
        log.info("Completed reading unread emails. total={}", emails.size());
        return emails;
    }

    private IncomingEmail convertMessage(Message message) throws Exception {
        log.debug("Converting mail message to IncomingEmail");
        String[] messageIds = message.getHeader("Message-ID");
        String messageId = messageIds != null && messageIds.length > 0 ? messageIds[0] : String.valueOf(message.getMessageNumber());
        InternetAddress address = (InternetAddress) message.getFrom()[0];
        String body = textUtil.cleanEmailBody(extractBody(message));
        LocalDateTime receivedAt = message.getReceivedDate() == null
                ? LocalDateTime.now()
                : LocalDateTime.ofInstant(message.getReceivedDate().toInstant(), ZoneId.systemDefault());
        return new IncomingEmail(messageId, address.getAddress(), address.getPersonal(), message.getSubject(), body, receivedAt);
    }

    private String extractBody(Part part) throws Exception {
        log.debug("Extracting email body");
        if (part.isMimeType("text/plain")) {
            return String.valueOf(part.getContent());
        }
        if (part.isMimeType("text/html")) {
            return String.valueOf(part.getContent()).replaceAll("<[^>]*>", " ");
        }
        if (part.getContent() instanceof Multipart multipart) {
            StringBuilder builder = new StringBuilder();
            for (int i = 0; i < multipart.getCount(); i++) {
                BodyPart bodyPart = multipart.getBodyPart(i);
                if (Part.ATTACHMENT.equalsIgnoreCase(bodyPart.getDisposition())) {
                    continue;
                }
                builder.append(extractBody(bodyPart)).append("\n");
            }
            return builder.toString();
        }
        return "";
    }

    private void closeQuietly(Folder folder, Store store) {
        log.debug("Closing email resources");
        try {
            if (folder != null && folder.isOpen()) {
                folder.close(false);
            }
            if (store != null && store.isConnected()) {
                store.close();
            }
        } catch (Exception ex) {
            log.warn("Failed to close email resources", ex);
        }
    }
}
