package com.flashdrop.flashdrop.domain;

import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;

@Entity
@Table(name = "events")
@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class Event {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "name",nullable = false,length = 200)
    private String name;

    @Column(name = "starts_at",nullable = false)
    private Instant startsAt;

    @Column(name = "created_at",nullable = false)
    private Instant createdAt = Instant.now();
}
