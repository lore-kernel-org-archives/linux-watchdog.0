Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118644;
	b=aqVFD/5JV3dIhDgduq6gsVyOBcxwXP+BAaIneVjRrirSQYDnyyX4FVi1NpiyBCtZUa+j
	 oCWyQraKtjk1OJjl3C0KH42a5E9KAZ1bGqjNcAnN32qO46mref/t4zxj7ieq3H4AbKySh
	 zMdP/sXz8DXSewR4IUqQKKHDhr62JX7N78UNfYHhvvZyCSfhzNpI2JMVY9F4xnJy2FTe5
	 WiJTk882x8pig5V/ZgOWSHPJlD6OxB6yGjKCTaEwKRZMNsTTZdTZnX1p8kGXipLnTkQh+
	 34tO2rFb2eCetlIQ0RvLWEMOlArkDjO7giRu3gX1xxr/yNlo9mHqHf2BI6wq25Fc/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w0+fqy2oRbym/XMplds/kGagzhi9REOcD7yKkGj4TOU=;
	b=X7Z0LAxodIHSgUP8uUeRsCYTiBrP4akWOAign+86HsyjVt6plsE2aXerd+iJ+su1Tfvk
	 lv3qCgHhmUCRrXxBfYNOyEVwd6BBwO9AX4fzaIN5SiNt9vuujH2YIXmkUyohADQeCWOGU
	 JPsjpl0qyAzlii8QRLC8vQK1CYMDHwka5dVovmAlwTX3Dwp371V+gzwfrSzphZ8CLgXe7
	 c82OFy+CE/gr/TCMlCdktnT80Vi7l9j+esfw3BZtY0w4Th4G5wh8VUxdFcroZGGzwJjuG
	 4oQH5QN5MSqdVMAh7UrKf/X8XCRh0bR2hTPqNgn5WOKBUREOINU4Qynx5gSOD6dVvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBhbLWQv;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EA3606A334
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EA3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tBhbLWQv
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2657883c88.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118643; x=1797723443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w0+fqy2oRbym/XMplds/kGagzhi9REOcD7yKkGj4TOU=;
        b=tBhbLWQvp9njnMOvJ6hHX9hEi+PpYz7h0DBxJAr3ruTqr5BP9qZ1NAy2NLzlXlq5Kd
         qd7eqfhmwDxQsdfRERDDnf2pV4k6sK4v16qP7uWdxqRIBbL4Q/rC2CEHaB86sERPgtWD
         M0KBba/Q0KfdhpgtJrmOVwoGaRRO2QebGNma0Sdz6RQEwgxKpzqTP/qQAs7KkAzYYyXg
         sIaFNjYpaCoGybOYeHkICwWXc2DkJg7iogdKU2L1OGYA8IQmV4nsVs94hgtK9Re0sjhT
         Jdow6e+JTKVhfK8K0fymEboPQXtapuOd+LyTDIviv2jHb3EPcLWD7J4E6rTnROcDAt6+
         GqFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118643; x=1797723443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w0+fqy2oRbym/XMplds/kGagzhi9REOcD7yKkGj4TOU=;
        b=oiEadPlZiUBehdXoON6oy/FJiHrHbFQURlGAaRFj3uz+e/FCIUv/O5POuElkJy0TLF
         WvyAiUDMSW+j/K3zflV1E+PZQEhd9I3fGVAsLPrPvIfce5JbGL+9fjJ+sPYk8lrOhRsK
         rVPheI5zWIvsxm1wIe3sr5Pa/3uWzj/kdccHKZjx7oBCGHQ1Fl7kDkN7cPoCNSzfwhAM
         TWk2qBRo7cE32U2DjXJwWoPVCloM/eRdphELwjUsOQTB3XNsjg8f4RFHPEtgI7f/Bz4Y
         9yBbJJNqcjz/RVwbCTtUyNJ1Qe4tupGN4SkDGuSywumhPA5vqjKhN/TLDNW+YqtQBSxx
         v0Gw==
X-Gm-Message-State: AB4q+uFmvUJvB5Tc/U+FBc1IOu6g4pbPnxJhPb2ixQX82MT7MfwuDJlI
	/TPqPQTgZFME8adhw4vDr3eMP6OMuRV1eMjHYKxdmEB1BINKZK6ei+oY3IFUTw==
X-Gm-Gg: AZFdTZeMMaWXIhshLjFdnU/AIc08HwKpUm+2uShmYi6mH9N9DRWHmqWmeXrBQmBD93i
	f/qFIUufjZw5B2a8wAPyFcjtRm5S03VfPbmBpmtei4RdRcCqMovQkdx6jJJmTXwDEyA0UJPCgNQ
	bg1oVDr57P/Y3aSDPXwM6d/Nl8qjQ3bHxFM20QXkqmq5+dunijfjWOLtNMGvKLxf5RW0NN2Z8rn
	HcSd86DTOsYFTOYvdUwVrvNNm1giNPTpnBROHa0BVSSw0+uoPA6DU+zwA439p1evYghO66cKTjN
	FTdayMkKRHtD1wixUpKPFWsU7CM+uDNhJUX3uw2bbhotA67G9BdoWp7h+7r2P4+mS04tqUKwNsl
	bBtK0mUWAqrUgSrebkALeU7nuMQ5kZ27pKb3+Yi/YttuO17QKlhMfI6L98YfGkzxU8xm1QHZguQ
	d/1HCVEDlmld3oheWIclzdboqjQ/sb5uE3KpFzeDLW4LaGhVz4nkjXG8eGGPb1TW3rGQkCkX7wc
	8SdEo8bpmOCrJLilu1gXmpTUSXXlHpSH5qbrUtBCX7E3YtyJxd1Yo79UlVwaiHJqaq93KevcAgL
	jEeee3DYB8IcAf7OlKwvkNRDCNGyOE3e17Mra4UBb4MyTM23aBlZxPrfSCEi3yVMCVJGRDtUsP9
	dp7kWZ6djIOt4QuzELdegm2gSN3aIkvVPFc1+cjswzkPJv7OkXy+Sk3NvK4yzsaZfVlLpV8bDFk
	6Q0usjejsx4y9sixHr+TJ91TcMRWqtjYUAJ/E0wlG65AQiiMTr1oDwhNA0iZY=
X-Received: by 2002:a05:7300:6c20:b0:387:43db:4d9 with SMTP id 5a478bee46e88-389f63c7a6emr3533402eec.16.1797118643505;
        Sat, 12 Dec 2026 15:37:23 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:23 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v6 2/6] watchdog: booke_wdt: report resets forced by the watchdog
Date: Sat, 12 Dec 2026 15:37:06 -0800
Message-ID: <20261212233710.415874-3-rosenp@gmail.com>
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

TSR[WRS] records the type of reset the watchdog forced, but the driver
does not report it, so userspace cannot tell a watchdog reset from a
normal reboot. procd for example logs "Watchdog does not have CARDRESET
support".

The field is only cleared by software. A normal reset through DBCR0
leaves it alone, so on a Meraki MX60 (APM82181) TSR[WRS] still reported
a watchdog reset after two clean reboots.

Set WDIOF_CARDRESET in bootstatus when TSR[WRS] is set, and clear it.
TSR is per CPU, so check and clear it on every CPU. 64-bit Book3E clears
TSR in init_thread_book3e() before the driver can read it, so do not
claim WDIOF_CARDRESET there.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 993e811ff9d2..e9f049b2a883 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -235,6 +235,21 @@ static struct watchdog_device booke_wdt_dev = {
 	.min_timeout = 1,
 };
 
+/*
+ * TSR[WRS] reports a reset forced by the watchdog. It is only cleared by
+ * software, so clear it to not report the same reset again after the next
+ * reboot.
+ */
+static void __booke_wdt_clear_reset(void *data)
+{
+	bool *reset = data;
+
+	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
+		mtspr(SPRN_TSR, TSR_WRS(3));
+		WRITE_ONCE(*reset, true);
+	}
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
+
+	/*
+	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
+	 * TSR is per CPU, so check all of them.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
+		bool reset = false;
+
+		booke_wdt_info.options |= WDIOF_CARDRESET;
+		on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
+		if (reset)
+			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
+	}
+
 	booke_wdt_set_timeout(&booke_wdt_dev,
 			      period_to_sec(booke_wdt_period));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-- 
2.56.1

