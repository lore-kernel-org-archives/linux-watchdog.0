Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112338;
	b=V0WOrZM//aGnumzTUpwgRgACaQcSFRfT7UtRAzYCcScBdV/3mkXK052Na1+L2y0knGor
	 6i70ICbUk5wZHFnQM6xLJWyedU5CoOhJd+Kc5MDNwmJ4YNfNAf0Qpm5y5TT7D3JWYon6V
	 k0xMGlDAU4NILm5xESeqGKkf2Ddp9Yr5zu3ELoc0+o34IptdWZfwPwG7h2wCffGU606+y
	 oDxSxUazFL016doUJ4Wnt/v8s/yr3/uvRIWHIrIfuruWgzYazxaVnMEjVrfKzd6iVX27c
	 Bw+l0qllzHu5s3MoqGIxkYhIxmH9+BPrNk1WHw4T9JWuxYPiibWXq+cJR85ylqR82fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
	b=2sUtopBEZ0D5GMon1sbasTo8eus3VscZDkJ5HK3XvX4hncyB1l5PgHgjHr2KoQFu6T9C
	 7KLKyMvN1pgcjQNqElSq0zy8CuV8L2e8kXNWneEaYSdR0eiv4vM3hTKYRBS+Cr4ilSSYm
	 LKrCyN/jwgm3bO6HHrqTqExbIhXTtQu1eYrHXnPwK4FCt96c31e+mU8oNSL/J57rGmhw2
	 MIRxY2Iri0NXvyr3hJanaHncRIqttRRe3Akcag7w0VfjN1p/31C6ot1SoWzXtasRNhE7F
	 Ndkdg0h0DebK2T+wMdMfsDV7r7lbgTO0A/EAu2emIh4cN88cOjuHDBV70LJS3DWeHHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDcxF9T0;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70129606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70129606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDcxF9T0
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so906439a91.3
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 13:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112337; x=1797717137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=kDcxF9T0mEqJSfz0l+KWgwHfXuPCXecP1A/3pKG86SUbyd8H+6AMGmhpNAVuUdZ5qP
         YZbYt/edbiQIYcaY/qtmi8U1h0h87dudCi1EtgVMSvo8dwYWRLxkCMUbuuN3Vd4BWgxg
         O+i0oVw0MFP37VzE4yjgjjZjLzvuRmDqvBymVa3LEyTwaQJm+9LkcyBWixX2A9saXM4U
         +yJpVSjJe4aqkLlZh+SCdtQlGeLhFza5+8vscfjJO1oUGon21/LnilwGAZ2dKolqV6OL
         taZd95ydj6O5igdnwutUy0tenYGp5AZQXZT6Wx0pk4VzIxVpF0UmQ3kR6cu141Yjxqb+
         9Tpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112337; x=1797717137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=AxOFjdLSt/rjmfD2Ps0eajNgV+fx4psN0FVRMFwODlm+2G9sTgAGTgrKZXQ1DqZaXU
         /702OpmZZFQACK/haoOlXm23pgHlxJDjwlDhf4oxIKt/ct+3vtjby6CiqATEvZ1EerY/
         EEsyHfkrXtuRbUFCOUCIFh8tfX/aR3tFiJs8dp6qXLjpCGwivZxbsrHiXYie5zx1vvf2
         iKMmd7u2uVnnkj5nKWbLhL4xwfrMg41y6jBcEI8lutj7gfIaYnjFjEBy8N+UYD9u+xYD
         +cXZoisrVr7+i/8cQ1Z4JhR0w8lFl7vcFuYvgh2l1JdM5SdEhcvSUASX2IjNQFaaGexi
         XgZg==
X-Gm-Message-State: AB4q+uH8kYzWAJi9wi6g7cVwDk5oqC5DiKJt7utsnBnc8zLhjCH/k/y+
	GcbPgU70CLFbpy79+cmDpY+3QbmSrlD+jMnJYPLLKlfDp7bZ9pzavh4w
X-Gm-Gg: AZFdTZejc2oYRrNXLjNinoaqZbpI8D0CazxDV3AwZAqrNkiRSGHSCcLEKtuO6VuzQCj
	4oLJ/uxapsUyTywKhfp1O2NHXijiGubJEZxSFy+5gniGu4UM0cPhmW29mX9TIE70TPc81egCn/6
	yU7cH5A3toePt7NO0OwmOLIw2wlJ3wZ0/w0QRWhtVEnxmoc7WHZJQ0cpZSw4rTnJQJhuvq6GsdQ
	LwvnqziYVmZtcU991HqZJgEgzWVnF6SucXlq6qot82a24yjDIUblBZ85HnYzSRSvPQthaHbibyb
	VtRUgI1zwQyv7d5YsmZQI9jLc4jHVuT7ymtR/3RhCmydBOdwy1yZQeCBNp3X0Ge4bYXYAkBUraq
	vWK8eb9lkRTDICMQZ2afZbxZbEwo3q+LUO3zs5mAPy5dROKqQ+waZiR5bA2I3U+89e6RaQ8CHEe
	z/gRsQ435iZUalnUA0DczJaBaATiYlEnAhbhUak1b20x0LOciKTk63c+euvCzElrQd4gmelEc/1
	YO4hKpQzPRtKCIcPtetdULiw2aqIjAkvRebAg5GU+JKKQbty1hVoXwl1ML84MP0PYGfz7KB33hC
	Sm0crW9Kd4bJxH8CUoXSpP3AdAfdqNE66XDdqgIzAOS4RFhJqkl/ym8Qp+peaLYiwO7LMJQAw9+
	maz8jThnoq/MH1aQY1OhJzpH55MyNokVrxYmt8gm9fP6z+yGLXVIEveRvjdOdskuB2D0Yf0WP3z
	YI1DPfrpW+dJ8gSX/lz8mD8ZQo1K45GOcV6dBRMJ5p44cHna+dDXHHZbxsG+yyR6AEj7KqLcv08
	F19FkCU
X-Received: by 2002:a17:90b:5343:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b8e05e0c35mr1759861a91.9.1797112336748;
        Sat, 12 Dec 2026 13:52:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/5] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Sat, 12 Dec 2026 13:52:00 -0800
Message-ID: <20261212215204.66788-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212215204.66788-1-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The driver builds for e500 and 44x/47x only (BOOKE_WDT depends on
BOOKE || 4xx, that is PPC_E500 || 44x), and already uses CONFIG_PPC_E500
to choose the TCR[WP] layout. Whether the watchdog can be stopped is a
property of that layout: only e500 has a period that practically never
expires. Say so in a WDT_CAN_STOP definition next to the layout.

When the watchdog cannot be stopped, leave it running and set
WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it before
that, as the core's first ping comes half a heartbeat after the stop,
however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..993e811ff9d2 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -28,12 +28,21 @@
  */
 
 
+/*
+ * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
+ * cleared once it is set, so the watchdog can only be stopped by setting a
+ * period that practically never expires. e500 has one: period 0 selects the
+ * most significant time base bit. On 44x/47x period 0 is the shortest
+ * period, 2^21 time base clocks, and the longest is 2^33.
+ */
 #ifdef	CONFIG_PPC_E500
 #define WDTP(x)		((((x)&0x3)<<30)|(((x)&0x3c)<<15))
 #define WDTP_MASK	(WDTP(0x3f))
+#define WDT_CAN_STOP	true
 #else
 #define WDTP(x)		(TCR_WP(x))
 #define WDTP_MASK	(TCR_WP_MASK)
+#define WDT_CAN_STOP	false
 #endif
 
 static bool booke_wdt_enabled;
@@ -154,8 +163,8 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * Only used when WDT_CAN_STOP: setting period 0 effectively disables the
+ * watchdog, as TCR[WRC] cannot be cleared.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +189,18 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * Without a period that practically never expires, the disable
+	 * sequence would reset the board: keep the watchdog running and let
+	 * the watchdog core ping it. Ping it now, as the core's first ping
+	 * only comes half a heartbeat later.
+	 */
+	if (!WDT_CAN_STOP) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

