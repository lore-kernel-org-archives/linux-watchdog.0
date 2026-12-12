Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050686;
	b=XmqpyvV72m4yM7ayHySu+FSD/b8DOmF6bn2kYGkVRKiFVBsbKSeNhaPIxAWk4sErYFwC
	 V1DK2Q4tittzLGvG2RKCFEDudHti+GPu71nnsXkznk8SfQDzqNunvJQVfSSWsjDWCdZ/F
	 rIFxQNgA24vPhRroqsHnfdyoGghn7ZgKX7omx6F7c3jAmYSsSj+z0Z/xwepzaXBSgGbP3
	 5zt+rF8mpoAdCBk4hi3B7sEnou5zUDX1O+lBWgyTrrZiEzhFkpAWAn6z1uVV29o94WGge
	 g/cf3nwCsUrk8j4TDrsSMoAoyk1bADshCLDwtM84L1vvAz/exSvyp6shIMaLSK1WStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UVpNUtZzd48c/4mLQiWBvUwjA6L547aLlu/W8VvMlvE=;
	b=T3h6iKv22huj4Nx5sUFBwDKw4GEuvpf40SOmincCiuA6jsygaqs/NxbdPt3hx9+ohbtP
	 7KWHtv1jkb8pgXIHmX5YK5VM8KcwZ/tFpJIKvo1haL2lnBxv4UuHOCW1nBFYDNwHhplsk
	 HXoB//wgYbWuaswW2GeqU3okyorW51EVlPKjiNaAB1UbG08YmNhEokzKqN4tos1jk3Xio
	 zcEnd9cbo6pWkMUJHCgYpuku/3x1IrJ6sDVtzhAxgtfVhb2PPGBUnsnwkJaV64FMh9tC1
	 W5rChAs6OVs7W9WITu1bDYJUgA4i2ZLuGdaJJlxe/Bi+n089al8RYGLf2bl40fLFdkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabFn8Zl;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2467606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2467606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabFn8Zl
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so2657010c88.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050685; x=1797655485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVpNUtZzd48c/4mLQiWBvUwjA6L547aLlu/W8VvMlvE=;
        b=fabFn8ZlKICLILuWhMvGIzoPQgqkNl90aDsmafvyfYUSziRgcRs9+pz+cPBzlQNg3f
         endiEETJcoZOBtyJb+NxARgY4jybCHVepS5Yn0ifyXGWU4jv8dKvdiHeB73kAORDmSSx
         wFcCd9hfYbWvAPKIVLgw0OJaVgh/KQnKU+dthLx0Ab67co93hoxN8Ll0uH5usKOaE/zX
         L2hEDHNmak4hKefC0dZm5DvNfDMo1o2E12zEVj6BqzxSvOsJZjSHw7rITUoLdrcGTq9m
         V6y9wXG9wIpBYPXgJDQQCNbVzU3GHR73p2snG9KQ4+N5vNCv/SOjqeIcqoY9el1kq2xV
         Z1/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050685; x=1797655485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UVpNUtZzd48c/4mLQiWBvUwjA6L547aLlu/W8VvMlvE=;
        b=z7nD5LIOJK7eEIUomkwR/bIyn9ArOZ3g07CqakKzctMj4yf9UkKwHzurfS3rngh3Vj
         O8lI+ENUHrJQ7Vq7w6u1ui71UDX8JJQMiJMFiAFU6nolH3BS87cEaqpzYspa0BHPEOP3
         Ds4zGU+yclHFRkfkZaaVjumQdpkVh9jBTzQCRJeLQNQqJnRfbxhgFAMQGGTYn1MN5Fjs
         DW4qFRnZuhpAu8hp2FVUeWeoDOhvZcWEgffF5lVeOwgTsrE92aElRd9ZRRp7C8BiN0Sb
         D/W0euqOfVcDEj3WHpHW6gEFGcDNV8K2uj2APyedXnQKb7IfIPtKzLtS5w6WJic1AaTW
         YPyg==
X-Forwarded-Encrypted: i=1; AL+hErGZkaC7c2azz43LMd4AhDd5t6+ixsElKoWqzmckv56X7FKo0I2mZCpVhQnjmZu7vL2z5MYP8mmNPD0KFxxB3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/DOwSzRudBEAnnym5wDjkLCVzvLY7MItO6njyxja9dsmnweLkL
	UmZSTE8tTuGYHx6fkVuvdzFC3SR+hHFfE4RI6BR+yTxHdcx1XL0i4wSK
X-Gm-Gg: AZFdTZcuyTINXG2iWGan1r2c1lV2hxLWND5LOrILQTpjqZTamGAvobwSW6J0Lww6c3m
	WBcw2M5ex7hSMRpnEfpN4wEyXVMvXzKgO6/hWgxLI+rQ2IHAKrqi0AyAHPSQ12pcEjb74riJZag
	undVC2YOZBqwpcZ3Ipu6T17AGiAqQTuWgbKaZzx/rY+iPnIOh0/tXY86cIW6aftq9hAUgM9h30G
	LcwEJuq55rM12jbeOukyQ+xYr71xqDILrSq/hxSNwx4MTsjXURoO9FSgUt8k2+xV6zbkmYTKdmK
	qg8XfVMrTVXZLiU/AJfBbyGTgkV4sOM/GR7ZNyQj8MKIgfdscDLjeO56Sj7Dfr6t7gYxRGhPWRX
	3nY+NoOcY94irUF6YOkWizqPNcPCVfy+eHpD+7gG1IjKeOyM+4Yp2jeWW8yzTcmMTiWK6eSvtqV
	ZB2vjL+k0PYfGz4TSZdipKOfXeROWBq+Owr7Vqvses0po4TocUAEG7pJZ6N29I0HdU6nwNMREP3
	9K6bfey1KGzdYEWAnf/h+7NWt+7E6JMkqAqUQw8Z+mgNNr8QhkBmUwhk7HN72GeXEiCxEMO3tbx
	Ys+aYcZPbLNLuZ7upoo+IgahEqCnv70FaDGYyS7sbXp+wvdVK9N+u3vRXQEZKowtpyk/fuzgkdZ
	oeykpAA38RHn7LqMCteZP42zyYQH3QMGAeoVvNeBDPAeb0skP1YHvMzCRkP1w9vmvqq8b0TSsbs
	w/8/8AuUx3UAlTVV9HMuPmYrLTIMthwMhlcTp8/9HGrZrN7ADkqA7TsTeuSFE=
X-Received: by 2002:a05:7023:c9d3:10b0:1b5:fdd0:6025 with SMTP id a92af1059eb24-1b621b0f003mr538974c88.8.1797050684709;
        Fri, 11 Dec 2026 20:44:44 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:44 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 2/6] watchdog: booke_wdt: report resets forced by the watchdog
Date: Fri, 11 Dec 2026 20:44:26 -0800
Message-ID: <20261212044430.1401390-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212044430.1401390-1-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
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
index e47427f35f67..d4841c6a9162 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -228,6 +228,21 @@ static struct watchdog_device booke_wdt_dev = {
 	.min_timeout = 1,
 };
 
+/*
+ * TSR[WRS] reports a reset forced by the watchdog. It is only cleared by
+ * software, so clear it to not report the same reset again after the next
+ * reboot.
+ */
+static void __booke_wdt_clear_reset(void *data)
+{
+	unsigned long *reset = data;
+
+	if (mfspr(SPRN_TSR) & TSR_WRS(3)) {
+		mtspr(SPRN_TSR, TSR_WRS(3));
+		set_bit(0, reset);
+	}
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -239,6 +254,20 @@ static int __init booke_wdt_init(void)
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
 	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
+
+	/*
+	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
+	 * TSR is per CPU, so check all of them.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
+		unsigned long reset = 0;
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

