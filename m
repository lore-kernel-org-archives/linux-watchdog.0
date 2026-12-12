Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050689;
	b=dtUS79JhSq2ExzSEsmlBZ5md3AnnsXWIZw5OwK3SygHgnpayKd2PcH9A/4wP+LxPSzum
	 1GdzD+zfJq/rUJvRiVbgAucamuskGEUBCYT0lFJe1AwzX87qEm9QJOgUZq+G33VFi2f50
	 noV8/qEefh2J1XjPKbFzjuxOyLtICatrs+nV5vFT8GqLfp5ov6lnbCPJ6XclG9cPvdyVh
	 2ieR2r+MlSI8w0eV2U38NF8EX9CiYph+fQS35Elcu0kOmabGqscsZQKkdgMvf+ZJzkp8u
	 A8KGeR1J1OIuTI/nz1vlmw+0+S7WoYL2ysT6/SCxYyuXgJSCaTXzR6FlbfZFQj5cgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNL6JAqMB6clx19kCyv8cq02NTmV5T+A3PK06m3zkkE=;
	b=J6HJIF0iB6BQb2E7RYxEKAAr/vnGeY5Z4Emw2i7duqBh4h0pmxQ0VxbtFg6WBfQPXZp6
	 Qlw0v+SrMkJWcC/uQL1RQylmMy4dRujs/yeyucdQBymrAI/ks5pQphGgZlinS2/kfvW4D
	 qRrVN8hzHVqdnQrLGpXc+rEIpJoqAAYe3F2Ma8fDmBnFucmSaSGiChHGWEwBA1C/nbSnl
	 O5N3vLxQyAVBHZNSSY9leHiD/aF3zHyCFOYC3iwHmgdC2w294r9MPK6F+2pWPOog+SAjm
	 99gkH1DQ29RtQ0IMJybute4qOth3mMRCJLSjzNlL1686NCnrCe2LBLKZLki4EBKLA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+47uIUU;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496F4606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+47uIUU
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so2253918c88.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050688; x=1797655488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNL6JAqMB6clx19kCyv8cq02NTmV5T+A3PK06m3zkkE=;
        b=g+47uIUU6NhD0qLKGw7EsiKE4PMX3BI5bM2Yq+LrJYFW9S90djciJ61e+NVzUwNalk
         Eq8cxVyk2qfraJ2R6Uvabtkj36Uxr4FdBJRUPvxc70lZWD3t2F1qZ7Wx5FxiiPewe1fw
         nHkj3aPL/E+945UdIXb0b5ifrovYDyJMpP6GnTlNI1oJg3cgEeCdvzeDnHsZshj/ow8v
         7c+6qYZpjfiU0UD3vn9avIIh5S/FYX+qzQ8NIuuwq/1ljQzsEaBv7uGaSTBTtRh63FjP
         RJClCGVGWYkV6/dvftsCRYhgaUqvcdUSA/0aB8t46RfPjB/Ggvge4U8L3CBMiydAmik3
         Sr0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050688; x=1797655488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNL6JAqMB6clx19kCyv8cq02NTmV5T+A3PK06m3zkkE=;
        b=UTOh/7s0uOxoAD+3CCdKDhgmKUCby3lQ/Wl3e7nMoLT24cFLtpOE+r0FBwMBkOw58h
         Lw6KjQz76aD6ELbC+EZdPbTF1Dbzz9uYz6WO+025KBPYhmIWy3uSJzasOj7REX8eX2Uw
         UryZWkTfNa6I91HliiORPrfX7EDmKtM8rSouL5wbC9IaSvuRbDRXFkBFPOdjVE/IYzNM
         3yvPZBhjQCsX77wk4X1egXePqwZsbhwpjGoZJbQN2VrbMsj4wBzapDYSRfJ0lbrHGMb2
         86sOx2QriyAIW/eUVj6KLr0UwzVdY5NjX/NIZP/VMFJ6ISI9+dbcRVA9wEm2nvDC5tN9
         Vqkg==
X-Forwarded-Encrypted: i=1; AL+hErGb4dC2+8ZvGrcai2NsnKYPByeLM8Tv4EGjXa7EJVPJ9xfYIIaa5rJun6ZawG7cBvshMC6QQxaxkq5wHT7x5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rp8WimEIyySd13q2Tl8r7Qhz5n8wTv6olFw0+IDx/VckCr3Rc
	CRYwvJ9WXKRByNu6M4etOwQu/yPaS9L2JD7S33QEoYSJncDVkqcgWk8C
X-Gm-Gg: AZFdTZfS8dbcsOzq+OZFlGqiLd2aWiECELb3ZDEFQwYdowpgu47UrZYxlHy0fMg+Mxv
	nbRebgtKOVhdp1kKULbTCvBkbNNFjusjMGXT2Jlrf+HJVuE3DFc8WPaA5vqhcjsFZ4hZL7/hsEZ
	xTkfWGno7jU9+WrkUx5raMA1uCJEqNQYHI0KOwlgndwMVkcjjL392N1SiuMgml9XnvJIhF/r6Gp
	Eq0GDYvCslDpKS8gwqZBa3OQ+XSLtsu5CzOFYiecvEl+rKl5TzOfUpyiXlAJsLWeMqI8eRLcbrN
	M6tJOxggMqjInnLoe36S95rFnk0fI8dZptqpEMqKBTgMw4j/k25kRnKIrEHhLJMQ70Dls/RDNaT
	5o50elGckUzaaUKGZm9nvyMwcFEHPdgEQeJSVeVfa3SRrHL8uF/u+ntPC+ixvQK22wd+wb1sz9U
	z4FU6JgobgoC4Sgm6M5JJ4IDlNCugG5ZLUUrK57jhu3aP+z10HNxq9Vk/sAigM2TCzEZDYmUQoE
	JUPQFKZC3/cN7MaGU0FSM6OagE+cbHAvS1HQnZ5IChmrMnyEgQkEWKAXSd2A2JZVjr4rbEbNy0Q
	j9QAVU89QKeev1nlO1osFerbTzMqDLo8KBC5R3UFOE1PTwGI5u+M2R3qQjm879zcpLWIEuw3Bbz
	15/N1qr6QADi545+WUY1FSDWOGJUJFcMA8L5mkxvde0t8D7B0vo3kgNfS1wkpUjTEJr0xAVcDzp
	lBgn1GVeD2HSqD5b8mspHRNsYMir+ZtYnJ9rIcknELxYF4Oj0zZ6zUdBQR4aoth51ZZqFPEXPQa
	94l6a9N
X-Received: by 2002:a05:7022:b15f:10b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b614d9217cmr3556609c88.12.1797050688233;
        Fri, 11 Dec 2026 20:44:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 5/6] watchdog: booke_wdt: tell the watchdog core about a running watchdog
Date: Fri, 11 Dec 2026 20:44:29 -0800
Message-ID: <20261212044430.1401390-6-rosenp@gmail.com>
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
index db4c838129af..f12610b998ae 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -159,7 +159,10 @@ static void __booke_wdt_enable(void *data)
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
@@ -224,7 +227,12 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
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
@@ -263,6 +271,22 @@ static void __booke_wdt_clear_reset(void *data)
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
@@ -270,6 +294,7 @@ static void __exit booke_wdt_exit(void)
 
 static int __init booke_wdt_init(void)
 {
+	unsigned long running = 0;
 	int ret = 0;
 
 	pr_info("powerpc book-e watchdog driver loaded\n");
@@ -288,6 +313,9 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	/* TCR is per CPU, and a bootloader may only start it on one of them */
+	on_each_cpu(__booke_wdt_check_running, &running, 1);
+
 	if (booke_wdt_period < MIN_WDT_PERIOD ||
 	    booke_wdt_period > MAX_WDT_PERIOD) {
 		pr_warn("invalid booke_wdt_period %d, using %d\n",
@@ -299,8 +327,15 @@ static int __init booke_wdt_init(void)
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

