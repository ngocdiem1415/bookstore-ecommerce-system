package vn.edu.hcmuaf.fit.bookstore.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "logs")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Log implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "log_id")
    private Integer logId;

    @Column(name = "uid")
    private Integer userId;

    @Column(name = "session_id")
    private String sessionId;

    @Column(name = "ip_address")
    private String ipAddress;

    @Enumerated(EnumType.STRING)
    @Column(name = "level")
    private LogLevel level;

    private String resource;
    private String action;

    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;

    private boolean locked;

    @Column(name = "data_before", columnDefinition = "TEXT")
    private String dataBefore;

    @Column(name = "data_after", columnDefinition = "TEXT")
    private String dataAfter;

    @PrePersist
    protected void onCreate() {
        this.createdAt = LocalDateTime.now();
    }

    public Log(Integer userId, String sessionId, String ipAddress, LogLevel level, String resource, String action, boolean locked, String dataBefore, String dataAfter) {
        this.userId = userId;
        this.sessionId = sessionId;
        this.ipAddress = ipAddress;
        this.level = level;
        this.resource = resource;
        this.action = action;
        this.locked = locked;
        this.dataBefore = dataBefore;
        this.dataAfter = dataAfter;
    }
}
