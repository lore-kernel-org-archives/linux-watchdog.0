Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046441;
	b=COSzC0gGNITOtsUJjNpCeCA0zOOBmefuZc9goUSfIqUo0HkvLDePglMS8s56OQTyKQ2M
	 GjCdo5ebjCqQCdFti0sOg2XEy/xqweuhX/QyiQsQ1tTQgi2C/I3qCQH587Ce4JEFbECxN
	 0e/2WRoeXgFYIw0H4HOhnAAOTxfJa2+qOxJUHkOOjB4SbSemrj67H1fVSex5hpABfOMqt
	 i5ZoN8ksYtZFEOfIk7TK428zQLdmJR9sBLwMERREwA20kI2yQSz1yRBcPah0pBZueFAEH
	 vnKyJi9ihAVGH7XDfp27beNtpCULQUCjp+tHEOeVV0Ku5XvPm6OioXeJh/DGoLwwKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BUHtvUUJoflGob3vsGKB16c3D6hptoIJ5DHPTFcgE08=;
	b=MafTPa57zCFCs5gZAwoIusluzb6ChB5zxTiZ/SevP5xt0agRwphO4SIpvb71XcbH54mB
	 kLbFmh/nYj9wH/7YyQPdnDpl1dupLElhXUXrNEmuTFMQnmzvjQDRx5fG11NKDHo3jssgJ
	 10480lIipLO8KyDYV6q/5Cq08kv1+GN/0/FnfKLpnPMxDSyjIp80WTjP9OOZZrMlOtrh2
	 F1txdyGTkURYemZRgtC8E3denIRDLcU4Sl1RE4skdjFcb4IJ3bN3mvq7j5IuuI22CTHH1
	 w8pO63U64/6yaIXVl+TvC2bDTYkfD0dxC1UPpdr+mPm9RcHrqMM2lUMRXvNZ5cY+nfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wRRnxoLT;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4566F606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4566F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wRRnxoLT
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f046b0adc0so9459475ad.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046440; x=1797651240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BUHtvUUJoflGob3vsGKB16c3D6hptoIJ5DHPTFcgE08=;
        b=wRRnxoLTgE+PinoKhFYGLiITd61KcvqA5KrJ3f7Ns+SXBk9i4bLfQy2cJ++ksbN7nX
         D/iHNmucp8L3b0At8n7BIVQQN5ic5HucmGJ0/8WBp57/IhMtzzTi8FdTcvCX+Z9Djhb2
         ZSKNsUX7POVYJxWVvE2KRGv9T6vjBPEcu/temlj3IFluRPnFu0zUgekuIMrv1Yxo24kK
         y6OCeFGf3WpaB1Nz0PrlFk/nfAtn8XPp3iA4Ru2LalSZW5TVNiGEMy7WoxyKhzKtDRUu
         HjuJNKBQJDUgZorz8FaLrDOMTH1HYKrEt6KVqhgX8z9cM4AYKW995DzKk79UTyENLLb2
         TV/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046440; x=1797651240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BUHtvUUJoflGob3vsGKB16c3D6hptoIJ5DHPTFcgE08=;
        b=NWxmOJqMeK9YR1nxlCgNUSUboG85aNh7/1/69PIv4y5XagesVJey3VnJkSay79+h5n
         DUKxza+kq8qm3nQgl1dFV6Og0o8Gd5hkl5Ax8vu6XxYxyeeQ5fOcHpq/wwArMA9RQgmd
         ZrspEBaKxRHvWfyavtlpWL2tDTimQfW3Kg0h+yBtpRNGn8dsDg5BV52UGi9XmUKK/y1N
         bewXxQqcgZhaZrcobnZBxroafh1bgxid8xOReem0xj436LRyFD09sxGvbMDK/Yes/EDr
         QWBsgv7Jo5sPe3PNmhBITj5QhsCv/6slISxdJcRTW0OK8uPv+Wv901hSvxHaHVbs7tKW
         QFKg==
X-Forwarded-Encrypted: i=1; AL+hErHUrVnASIG1LMGvUU+WJ3i2TihMJeG2mgclN3NpoWhdS9XJhepojAFPmKCTmK+gYhVUttFkdWx65l7UGtgy7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzpjbvfLItuLfOewQIuIu6D5LrIDXKmuz9eubnZkqawRjCh1o3
	T+c1BZTjCxo1iRyP1sIPAzOaQhhY0Q6iL3yljYFg87iqyTcExePDeQQn
X-Gm-Gg: AZFdTZf4u1+aUN900uib/OftatggPsKtyDMgixvccPRWYnoCUPWp8fcYuMTGMbOHbnO
	u9CqZqp8DZ5i739g1Yw01zRWVnJ+QqT2ne/bMKIwj0B6NSuj8uF6NE8yQriPsujqD29Dn48RqBd
	eFaVFG7t0HXod2jh3gJELW8KXSXgeojBsET5J4xoQM/gM7EYi317nvb1ZDYGOVtlY1/nyrEf+xj
	mvICv0erQbmI5UNBfwYpQWJtb3tY7XR8T90Yt7K0NRxXrtMkGBu/7Jmwvz7+gnyG5yrZYSZ3RmF
	Kkikve7bcvwCHFVMGI9qwI8ajyU4ttjmvDCT+/VPkIs+/u+GHkDDHuDMGPVEcIxx1E3P2WzDmKc
	OwJY2HTtzwaA1WdLHf0jclAupNi0inKGB7MmJPwshJTvPT3QhYurw2Uf2gaX7wKE/ShEFyZFtCU
	A+yFF3oBmeRZJw3mnEo4jBCRq2n8agAtT3WZ514asfZKiI96zUuoa6MTEZ4T8JGt+WSQ3OlA4wk
	E6wyAZMaMS9QFLvON98CFZQ8J11+8j9gBxDH5z0CBA7dBAwoM2bvDVMpZGLrYly/+QTRBLt1tEY
	kIjbuWOglgYSZS2/ga1PNdvXzc3XygSdFpkGDAvI4KJxMnECIqu/tseTZHJF7vV5RF0UiofDuyT
	sIWVhacIx56gtgvRcr7BCt+xy3zXhWCCHAZMZrJNsD0xRO+7vwiqyqzL2Zzqnof12R1W0QcodaX
	LcC1gHm8kYGWGzCqdAiGLydBaGxbUcgWm387jPfM2idSrRMMCiOBZzRk5NXCg9
X-Received: by 2002:a17:903:3807:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f49f582d63mr4627265ad.67.1797046440423;
        Fri, 11 Dec 2026 19:34:00 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:33:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 4/6] watchdog: booke_wdt: tell the watchdog core about a running watchdog
Date: Fri, 11 Dec 2026 19:33:44 -0800
Message-ID: <20261212033346.1029423-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212033346.1029423-1-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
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
index e4d0e3da7248..83b63144825e 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -144,7 +144,10 @@ static void __booke_wdt_enable(void *data)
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
@@ -205,7 +208,12 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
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
@@ -244,6 +252,22 @@ static void __booke_wdt_clear_reset(void *data)
 	}
 }
 
+/*
+ * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watchdog
+ * was started, by the bootloader, a previous kernel or this driver before it
+ * was reloaded. On e500 a stopped watchdog has period 0, which practically
+ * never expires.
+ */
+static void __booke_wdt_check_running(void *data)
+{
+	unsigned long *running = data;
+	u32 val = mfspr(SPRN_TCR);
+
+	if ((val & TCR_WRC_MASK) &&
+	    (!IS_ENABLED(CONFIG_PPC_E500) || (val & WDTP_MASK)))
+		set_bit(0, running);
+}
+
 static void __exit booke_wdt_exit(void)
 {
 	watchdog_unregister_device(&booke_wdt_dev);
@@ -251,6 +275,7 @@ static void __exit booke_wdt_exit(void)
 
 static int __init booke_wdt_init(void)
 {
+	unsigned long running = 0;
 	int ret = 0;
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
@@ -269,13 +294,23 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	/* TCR is per CPU, and a bootloader may only start it on one of them */
+	on_each_cpu(__booke_wdt_check_running, &running, 1);
+
 	booke_wdt_set_timeout(&booke_wdt_dev,
 			      min(period_to_sec(booke_wdt_period),
 				  UINT_MAX / 1000ULL));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
 	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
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

