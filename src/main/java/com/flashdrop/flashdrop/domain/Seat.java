package com.flashdrop.flashdrop.domain;

import com.flashdrop.flashdrop.domain.enums.SeatStatus;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "seats")
@Setter
@Getter
@AllArgsConstructor
@NoArgsConstructor
public class Seat {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Setter(AccessLevel.NONE)
    private Long id;

    @Column(name = "seat_code", nullable = false, length = 32)
    @Setter(AccessLevel.NONE)
    private String seatCode;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private SeatStatus status = SeatStatus.FREE;

    @Column(name = "price_cents", nullable = false)
    private long priceCents;

}
