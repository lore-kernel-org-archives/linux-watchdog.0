Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969296;
	b=LBIBm/sbnUXHkqKMx17pQTj7iB1KpSBgC9LIeIGlrVnWLjSnx76JIxz+eJExz9i3zQfW
	 LLSApkZmdqMsZuyTPyIqMLCW+2bl/VW5M1t5n4ZxDbYZWPzZwOQhE77Yoe3RsuVhhFLwC
	 Q36nuNmpgmrghEVm958hstdNY0uSy/T0KCs2rWQaqdKQVcgeiC81djD2rpr5ntj7XUQ05
	 +hf1ZJTRFBFGsAtcsgaMHVvy+BYi+0mS05b38GucwdEtiHZUnwMajJmnGXknGKmMexN9l
	 rdn88IXTr47IZ1IHY84BNdcSJDSgFvCrGeY4LuF3GyQU1JnoXifXinx/2PQyY8r8O6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
	b=q6EgLagOYe8oNZ5vxClsMe0K+eEICw89wIfHb1NcSkljFv76Xabvz7wFme9dQ3QYQuxf
	 9RDmQifUUvWqbs5oAZ5wOCM4Gjuu7e9GDCSdZ8D2Dc15h2qWX/O2KHQ4S6e8RhuTz9kUg
	 ULsfwM8NempJBmrpufU3MyccnmHtRU7vdhen4CeNdpd9tKLHF4qImKKVhnzHUC/KlxfmO
	 IrjT9Hh/+38NctE4GWU2aS45fts4on+dSI6Xv0oA68Um3a5GhG1R4LjEQ+Jm89ZIeJvAW
	 gEhJaeotT9PasxFprto/MpFXfHxfODHh8gzj1NYAuuyMr26Nv4jXVKolQ+bdMgp7o/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=eyuIEtXH;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C34606A325
	for <linux-watchdog@vger.kernel.org>; Sun, 29 Nov 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=eyuIEtXH
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f045b921caso54656975ad.3
        for <linux-watchdog@vger.kernel.org>; Sun, 29 Nov 2026 08:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1795969295; x=1796574095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=eyuIEtXHB9ry9SuPRoYKti4EIuBzh9pMLWwwUEglglVlnCivQOG6jxtKUUKeaTzGwJ
         SX6J1Ur+7E6cr+SJUOEPPwIXG6XIsx+yQl9iuWtYFGK4QkTvuX+fYLjn9+ekaGIepfDO
         7MXAx8AV2mqolTpc/4WOAQ/MiA36NjG1zAF1Yg6NZHzOt1zZ51e5fMULrrtcqnihvSp5
         ZqQYuBwLliJ4iSqi+qZA1zNUXEvr7oqcHWhP3ldcUUf5qzAiO043I6r6Wy1qMhZMTJmj
         jDzeYjkWEeQOCvywbEDZj+cU7+aC21ujsXhdViSJ3+fYTHq59k1Sk7BgdD+iPvBGWuGF
         kyyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969295; x=1796574095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkoFsCVOv+AkNvYvsUu1UAEVmfetl0BTfqSFjF8gu68=;
        b=vqNggVKZK7spzzRBNPVHXJJPjMz94PpbuuSjUxhTOyfIMr4uLrmIGGIZraO3npepfv
         j+ONCL5FlxLCjpN/JOTduWTa0ejPrQJwufJ0RDMKqT6F+irtFH3pGFdACUF0rlhFI63U
         DremnJIUNRP1JyqfmRjMMcfmPJwfjGiCDIUscmGsHVjKRz6CONuS79lkD5USgNHq5auv
         azeKzoKt1Nc6girNDWQkRuJbIHQ+WwYtu5T9F9/AEb+sHDPL2ZGV7tz/Ob5zVJewTGPb
         aSyAL36X6r13sT21dGw5TRXipBHpX0Dh/blTRX7UBSXRorpcwOgNfH/0ubbHAsVdsfEE
         CIzQ==
X-Gm-Message-State: APuU4Z+fhbLXST38jidGa0G4TugtfNY12AuIhCFlenn5mqT6squIUveI
	yCm5x6/yYtoDZ4PZiclwT+05sI38h/+aJs6lEJlFBRr8ZFookxLWYTKfFhgI61jWWdMa
X-Gm-Gg: AZFdTZf8pgepNx2zIb1dKXU1JugTA0IR8jAUfQPXaEBWIDf1fdS48eZ9xpXQIkwxRne
	zN4R6PjQKBn+NJ9lbshBhXtk0NBo6gEji6o3x7qcySZ6XhLSG0jGQDOQ/RNtMAVIjljW5EoMX97
	t3AtKOE9OWDrcGnA3B0dJi+6zKOPgHzA6escQrPZajNr5N1eTSmwjT0VJ4AgD/51yaUO8VsQIxR
	MeREdfdqsyCvMLkyGYQS55FeKXBhYuhicT7Ms0gcss73CHpxSOVIPy/dXO65t904xUJwqFlREOx
	/mKu2Gcg7wd25JdSuvK85iqDeWw/Zt0kqPtM72/GKpRMPiK+ALKxSYaaIK9jj4gUdRL2/R4Ld89
	FnYB/+vFMb9D7de5uHgeFzRTFYV4cR/JplGIBFEIUYDtBrq9n1kAl09tMe4ZQVHzVYhK5JWi/N8
	L//gmmDkfKPPacx9zryNb9wuGZjUFbvr3UsH9BqhsunEKnHfZ1V2mN1UpU6ewcQdym/IoNgyAev
	5y0y9jJekBKgie+K2smfuBzuSeHVEaiDwhDZfJPY+IMhAKGsfWbGVb4waVVTTP5xfNZn7KX6SuC
	fRB8ZT/5x2MvSA+zoJ/0SxPnC4k7jYosTGy3rxKRFg==
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f03f1cf406mr361997835ad.57.1795969295496;
        Sun, 29 Nov 2026 08:21:35 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm151622885ad.13.2026.11.29.08.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:21:33 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733 compatible string
Date: Sun, 29 Nov 2026 23:21:18 +0700
Message-Id: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Allwinner A733 SoC has a watchdog compatible with the one in the
A523: the control, configuration and mode registers sit at the same
offsets, with the same key fields and timeout encoding, and the same
choice between a clock derived from the high-frequency oscillator and
the 32 kHz one.

Add the A733 compatible string, with the A523 one as a fallback. The
A523 entry is already in the list of IPs with two clock inputs, which
the A733 watchdog has as well.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---

Notes:
    Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
    next-20261127, built as a module for the board's vendor 6.6 kernel,
    bound to the watchdog at 0x02050000 through this compatible pair, and
    keep-alive, magic close and the expiry reset all worked.
    
    WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
    with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
    32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
    from the 26 MHz DCXO side). That is the A523's assignment; the A733
    user manual (V1.00) describes this bit the other way around.
    
    The node will follow on top of the A733 .dtsi under review:
    https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/

 .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
index b70a6b45a..c49abea74 100644
--- a/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml
@@ -34,6 +34,9 @@ properties:
           - const: allwinner,sun20i-d1-wdt-reset
           - const: allwinner,sun20i-d1-wdt
       - const: allwinner,sun55i-a523-wdt
+      - items:
+          - const: allwinner,sun60i-a733-wdt
+          - const: allwinner,sun55i-a523-wdt
 
   reg:
     maxItems: 1

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

