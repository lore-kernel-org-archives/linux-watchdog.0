Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068946;
	b=MS4VaCgj1vThRSYWuK2mftj+Tr5WUGWIL5ze4Vn97Zrx6gjOiK0s0695nLbIquJt3sHX
	 cNdV69j4+S70Wr3qm1NmXZhdzcs17BDaqGde5PIqratjv1Tmb9Zhn1dzl+VnyM7m9wnyj
	 EZNMIQ1oHkkpD7mi9FkNrPp2MaAExnftdrkj3Ur5EDdBrVo0tstDwcNcd9w780HObKgfb
	 /pt+82MxU12bxaCBdCyfbW6Wc+vMEcXNQvrd8OVyRnrYIKHvqK5+MoEMoXtALWhDgTWMP
	 +pQCkrqkc5u2/O00OHEjo28cXkwhbCnIUC05hYTERgEDgNqMCGY/v4q4rFUvogUz2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HFIGNB0RA48ot6jnSzi8yfk3Vc+GZfh3nsQhK5wTOlQ=;
	b=Cb8FGqbll3vNVIYW7qbOIXB7gslvESXrEEU7E0O795DFuBir4BZXDs2IaRyU+zs12t4B
	 e7fzwlLIhtt/GwkFWmhenWim23+gcigD0iKqCeY9s+XAZmfz+uHoOHZ+LMVeAMQcHvdO1
	 1LZD88OUSfqPpqf4LiNIH7sqxlZpEVPPtG9T9hXwoveTvCrPzGB+xS8X+8sCZ7HtHRJRF
	 udwHvfNre1P3QfAC07NMHhCPVffEhKO8rKcW4v1Vv2VCqGhUlqtqWvdyksrafeh53Sv18
	 biaMVKgqssZooaAPgkXtnqULgmSEE0frLhslAOjEK3Pa5m2pvcWc+0rWkowuofu48hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It+I42mt;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4F5606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It+I42mt
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1141497a91.2
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068945; x=1797673745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFIGNB0RA48ot6jnSzi8yfk3Vc+GZfh3nsQhK5wTOlQ=;
        b=It+I42mt/mlHWow737c9s3FmvsqRSizXO7Z1e0jEX/rIq+Hd8VR5oe/yq8gVuuOesn
         dmgeWdCoHb5g/M1kufaI7tNyJ2Suc9uN3ncpIN8rQm84BjqQ2N+9svOU++513LsYYyrK
         URULFjZwxVR8pb7UCrqK3tf90JlyvbKtVK9LApSF7oF4Ou+iZbXIBlF3hcN4BMeZmm6s
         NDNlwJpJLFKl7S58iK79gwVl19MqNUuI4sM/tRYc1fLHP5cFLNUIu5LvuAKzONhQahSR
         Dk/lpRl72NcA2CRsPoEXV8DGFbqQUpK1rCz8eWFHCtyCP/EzZBNXCPcUCUw3Ib4XkwEc
         zb1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068945; x=1797673745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HFIGNB0RA48ot6jnSzi8yfk3Vc+GZfh3nsQhK5wTOlQ=;
        b=DwSwueRbcU8o5oWLn+N7KjV51eHEfdLHgf/0W1LpRwGd2vEcZEmuFSzl16pfuyqYrw
         Ypery96YJnIlfRjV6sZCwMt4ZtYJLG9ZCp5MbjesgC68vSGbP68MOR7RHRTGOtVMo3BO
         NkcmASkBwHEtfFKyr/ySe+0iAb2rgUfC2ht3Aavv8v5snOEmDGrPSwVLaaRHDJtrlq5i
         4ujeW6CMwhCeF2rX04guUauHvHxsro6Oa/PsxVm+4zqQSyTYv1RCmpEuDSmfUAtHUw7q
         r8FojIS5qnPYWwuc3oIbaGTqZczdm3ZReweDOEoLbz2G/f25RP2F3dZjbDUIk6f1SvFk
         M2fA==
X-Forwarded-Encrypted: i=1; AL+hErFZY8iX96gXzvE3JoRXBwE+KWixBx4UqJBtjQWp1jJsQ/sP7awP9YehgxZjmvJcykp0xqs7adWi0fzDfhw5ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uENIEwRdkHEZfOY2irdufaj0cVZi28diZr5Kp6k6N3riByM3zd7
	dxjBqdzjlT3Gutglbqik7LbFxUCWs4XghCBm4WxBWHRYTS8+YuLXkjII
X-Gm-Gg: AZFdTZccxddEh+VL8RNcz4/VqO+bLwEsqjuoA++B2TnomYW3DoJsIy2T10jBRvj6oFw
	d7eJt8GfJ77py9uDpqc7OE+JjeOsXmnoptxzmEEi/sh9ZYsQvVSIxqKTtvjnmVZeZEdzViZNzeM
	kOXaJnEYlJHBNbtHkPv7Wa8XGf9wnZ/I+eV1eWK+mZI5Dz4qdAU9H5ydCiOwUsOuQa8qYQCVFIG
	OwqYf9LDXwM5BjuNRKrBVopcOC5B7x/XKIaMOj1UOtwBL/f/7qiQh2mKECT/2dMisV6T0ZXoyNU
	a/nWXLlDdHPk05Dz2vuXDAMJ5cjZPXGR2OpM6q3qkmE4pcznIyD2eQG/RxJS21fOCxxLVFfImV3
	2/bAf87UmfBBmJO2b12OC5JIh8XEJYSd0cNJcTvKSue/5OW1j9VpG9V54FyQOT7UesqapV2IHUt
	SCzN0QNCPBe5ljkeYr6yk9KNzWtCbfNN1ujSIAwEnYw66iYNQwKowUULlzSrf63vLa9SJEWEdk9
	fbihlv7y1pmiXLmSrM1ws1XCZOeA4+iSQjXWz9B3wmlHJemMF8QWW59gHy47ZthgJJX9t9YRk6b
	IA43ZvoyLndzXKv4mATuHNRmPNQlKXmJMwjAa5gxD79btokpn+DfXUYNtL65rRqu1sDO+DOQzSM
	+grv9hk2F7AY37yDT9ILyttDeNHZtsDlQO3tkJ48geQ73/33NleRsQ6BZ8suu2uM5n8/fU35hnZ
	kr+7A9SJQ50Hq4Q4CoIjLeO/he9IVFH7ueR4Kcm7zXjBv1uEHGbs8bn8DlKBY=
X-Received: by 2002:a17:90b:1d47:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b8e067b0b3mr946660a91.40.1797068945070;
        Sat, 12 Dec 2026 01:49:05 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:49:04 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 5/6] watchdog: booke_wdt: tell the watchdog core about a running watchdog
Date: Sat, 12 Dec 2026 01:48:44 -0800
Message-ID: <20261212094845.605218-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212094845.605218-1-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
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

With booke_wdt_enabled=1 the driver starts the watchdog at boot, and a
bootloader or a previous kernel (kexec) can leave it running, but the
driver does not set WDOG_HW_RUNNING. The watchdog core then does not
ping it until userspace opens the device, and the board resets if that
takes longer than the timeout.

TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the
watchdog was started. On e500 the stop sequence leaves it set with
period 0, which practically never expires, so that does not count as
running there. TCR is per CPU, and a bootloader may only start the
watchdog on one of them, so check all CPUs.

If the watchdog runs, start it again, so that every CPU gets the period,
TCR[WIE] and a reset type, and set WDOG_HW_RUNNING, so the core pings it
until it is opened. Opening the device then only pings it. Do not
change a reset type that is already set, and only write the period in
set_timeout() while the watchdog runs, as on e500 that would start a
stopped watchdog again, for example when the driver is reloaded.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 41 +++++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 6974d4e76059..a02527f811dc 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -169,7 +169,10 @@ static void __booke_wdt_enable(void *data)
 	__booke_wdt_ping(NULL);
 	val = mfspr(SPRN_TCR);
 	val &= ~WDTP_MASK;
-	val |= (TCR_WIE|TCR_WRC(WRC_CHIP)|WDTP(sec_to_period(wdog->timeout)));
+	val |= TCR_WIE | WDTP(sec_to_period(wdog->timeout));
+	/* Keep the reset type set by the bootloader or a previous kernel */
+	if (!(val & TCR_WRC_MASK))
+		val |= TCR_WRC(WRC_CHIP);
 
 	mtspr(SPRN_TCR, val);
 }
@@ -232,7 +235,12 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 		timeout = period_to_sec(sec_to_period(timeout));
 
 	wdt_dev->timeout = timeout;
-	booke_wdt_set(wdt_dev);
+	/*
+	 * On e500 a stopped watchdog keeps TCR[WRC] set, so writing the
+	 * period would start it again. booke_wdt_start() sets the period.
+	 */
+	if (watchdog_active(wdt_dev) || watchdog_hw_running(wdt_dev))
+		booke_wdt_set(wdt_dev);
 
 	return 0;
 }
@@ -271,6 +279,22 @@ static void __booke_wdt_clear_reset(void *data)
 	}
 }
 
+/*
+ * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watchdog
+ * was started, by the bootloader, a previous kernel or this driver before it
+ * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, which
+ * practically never expires.
+ */
+static void __booke_wdt_check_running(void *data)
+{
+	unsigned long *running = data;
+	u32 val = mfspr(SPRN_TCR);
+
+	if ((val & TCR_WRC_MASK) &&
+	    (!WDT_CAN_STOP || (val & WDTP_MASK)))
+		set_bit(0, running);
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -278,6 +302,7 @@ static void __exit booke_wdt_exit(void)
 
 static int __init booke_wdt_init(void)
 {
+	unsigned long running = 0;
 	int ret = 0;
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
@@ -296,6 +321,9 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	/* TCR is per CPU, and a bootloader may only start it on one of them */
+	on_each_cpu(__booke_wdt_check_running, &running, 1);
+
 	if (booke_wdt_period < MIN_WDT_PERIOD ||
 	    booke_wdt_period > MAX_WDT_PERIOD) {
 		pr_warn("invalid booke_wdt_period %d, using %d\n",
@@ -307,8 +335,15 @@ static int __init booke_wdt_init(void)
 	booke_wdt_set_timeout(&booke_wdt_dev,
 			      max(period_to_sec(booke_wdt_period), 1U));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	if (booke_wdt_enabled)
+
+	/*
+	 * Start a running watchdog again, to set it up the same way on all
+	 * CPUs, and let the watchdog core ping it until it is opened.
+	 */
+	if (booke_wdt_enabled || running) {
 		booke_wdt_start(&booke_wdt_dev);
+		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
+	}
 
 	ret = watchdog_register_device(&booke_wdt_dev);
 
-- 
2.56.1

