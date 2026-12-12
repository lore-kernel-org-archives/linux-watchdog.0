Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118644;
	b=utjPDJScg6/af6TRaysc1a4iwA9zTPXZxw/VfXo0zvP7+KuJFNNSlvuUuPuvnmYL/Qgm
	 eLyQ68Yi8NThk1D/zN38FRRRRciY1lW+fB2QmGPXrwIihZzuCCgnlHhueZH7e6wpGXM2G
	 rvh+hY7VyVYoN7yc9ZxAJsyejwtY7jh7P9lmtuZrOW5UEFHXXXAqVeXJyipZZv3TSIkdt
	 GLDFKaccixlBXBM6woyO3t1Y+KmO5HxrxPohJYwtyF9sWK07KVuljXsT9IYBM3zq+umBS
	 1qvRgwUHEWdc2cYxEA4VxjxpbDc8qfX0pAKtMuRqqN1z0Bnt88IXaxvJq1G3ElZDtzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
	b=w1pdUvdmvCDDd55zh4Yhlck846rU3fvbAVGRH++D+AdggnHL/vz4u0BDj8RnsDI9pyqC
	 nCri3m3UBpvCEqnJemu4mETT2edx6/8/P9n8nOfUxdtjo0xouOPEnn6AHRwSag+a96r1L
	 AnErXkwFV2itRnbCeCGPQfMHlHWrynB1hrpgQkdCi5DBGlvOPro/HlsmLWuADK+Q5fsOh
	 FUVqBc7ccBoCCD5t0TLRKM8U6Mx/82viphq43lgE4sxlMk+8R1zlb+lA9V2H7hcpxBByL
	 idP0j5JwjghWVI9DvlhIsqEYArCAdqDzCR5xLhPmjFNsLBLJt679jIgu5zpFQXTdekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvXIOe+n;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90617606A334
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90617606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvXIOe+n
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so2768110eec.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118643; x=1797723443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=JvXIOe+n/LUqPuQryTI/cPClQTyis/Ciyl19NCUeMRNtGdCHg2bQLZTr8qxpaYpw+3
         XArG/QVgF8wp0JJr5eTj7BYbiCJI4ELt5fdjRkiDY68+fagtkL4MHzy0m2mx2vO7nDF1
         okcvJ/QJUjRJSqs3X4lgDa7vg/Tgn2UKGLfh9xrA4vu4KKVPQ46V0/sAuLc3s73TxbNi
         CumrQsBU4uHRvpE0bdQxZGy+hdtK7q7Pueb2hG4IoqB4dmJVZLJ40gVPbrTeqjQtm+Oa
         qZbE07fjFI3oEBx+6DZaOwG+hKdJ/o1pxMRQwqn10LPX/01frHMs8uFvsWEZSEhIPQ5+
         GuOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118643; x=1797723443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=sFuKC9bWMA9o+ICKxW0j0SGpvTSuxvLPZsAEPtT44xsF8tCS1ZIr+xs7pCAKCeZl+n
         ehby2uP/3J8YMKDXAGSxv6FdCYLYbGmONjr2RNjaeZi9Qed8+b+Zl6cGxslw9jcqlQm1
         Se0+HEmRRXsh7veVqkMYcsPx/jyPFRyC4DTtafZzH5nzcLh/wLFqfTdW/1RPn4Z02VMW
         SaQHKTYrKRjDBn1pya2B8fYQJUc0F+jS0wpcIWWDNaSj08PYcFBbpjuQRCk1YWNf/w4w
         eDB3VQNBFGxKnMY+kKmj2ggRtVoxaT8xJ+NcAur4vpjTIzQJr3mHfGPWYAMOqLhx9/tG
         EFMQ==
X-Gm-Message-State: APuU4Z9gIlEEoNifrY0KH4Gpgs333QZNy4VoW+MNzIWYveO5XmmcaoTu
	8quMvoceCISaMCMJRKjPXXZ6AcK3lMZ1MZQwR4w5VlB68duY0itbrtkO
X-Gm-Gg: AZFdTZdxIwqGUHSY24wpihKoVqukjl8Hfrh6NCklVMYhj6RvjGUcncFhl8XGp61ZvAt
	bpu+okM4fl6K6BT5dW93RmBWBvoBWe+hSwkXsn9buwTMtXfpVlsM7xDogu4ro8gLMCbqyWnJ7Hu
	F+yVwhWA58DkxUo1YmggMTyJmzUhSK98kWvu/B7jyvYZ4IvlkY46SOA2trE6absw1aqk0txgK+A
	9lLC4FcqGTNFi0o3A2PajxF/n71ZIUK+oyDbV7t4qB4Kcxn+WPzPMIFlYxNBiuGLVX5UD9CBops
	vEzsGOnqzZ2v16aOuypKoJjCLgWt8VIkAw8tOdVBvdqtgwCBs917Bo7m23tununoKvLzKIAHFCe
	owl/fgzISItQfFu2qETkhHcok/jg970IVx3Q+ghQ6DhfTTvLo0zToD19I9AM8K57b+k+lN6TRmG
	FYgNbf6j4s2jSD9N44Hp8GylaQOlJaUHhxRA+QU0If+0b+dhoRFW6cVHT+lgWwR123qYyn4cBPa
	ju0OeYCvEUMZ9tE8Do/oh9sJ0yXGbCssNY9f0czKoH1gjyilCEcsyeo/g3vub+aM9prjvj8wY12
	cQA7AaObDqu/Mcz1cN6CNR5+YIYTmZEYUIE0el1fjQ5oQi1qDLmsNYViEdmvR4GUK0XbS9qHBY9
	Tl3tJ+VshTq0t7Ly1qEwW3tr2D8P4HEV3onL9DquQU6vlnKvXWPUUkYSZDXYIvRlDXIyPt63muO
	z4ugC60xUrIKc54D5fwVf1w6PQYIoRuIwHe1gWvPfDzr00MPkn+SgPBDBDvNUuv8h4gz5qooFla
	jq4SMue
X-Received: by 2002:a05:7300:434a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389f63ab70bmr3670990eec.24.1797118642502;
        Sat, 12 Dec 2026 15:37:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v6 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Sat, 12 Dec 2026 15:37:05 -0800
Message-ID: <20261212233710.415874-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212233710.415874-1-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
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

