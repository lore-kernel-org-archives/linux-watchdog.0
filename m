Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351970;
	b=JYgou/1gTFiHe1yOv+d5cf95oQuRN63fHvBjQfFcU7teCw7E43HxmbzZQwUgLnPLLIl+
	 PaRJE33ZZKSOhA2daMNmYMNhi8//jo764u0erwVkHyUfs+d6GoC0hK8AgdB013fXZZU+b
	 bdAohx9v2WybovYzPNJMO7rBvHQQRGp5X+XJYROAG4GLdtCaZ8W98iudDuF0Jr74RGf4Q
	 hChegS6oovlrAXbFEIdGSL+9T5fJBodLqijNd9t8I3JWjuG85pEddCTQd0103TBG/4XN0
	 R3EYU8i0TdsNFHHK9GCblhaYN4QRo20Gx7oBvgVJC5uBVika1ouy+k/Xx4w61WGvOHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351970;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=Qb4Znvq+rSh26dOrexV5cqJ7Kc6ZYhXXUdaXCVODv7U=;
	b=yJ+39BQSKwmKFCz3UBy7QKiSgJP+NdPlA1+9n7Yxvzp2ip3ywsG27d20w/fPbcbSVRzJ
	 zjduaSZo+SMnzZyiduwWBQwsCrrVpI5RUTNNVq3KfXQHsu2vfPsYKuOmYLlHhZ36fi+ke
	 ImligUz41i0aHO0KtLeNWX7CWp0aE5fzto/wNOz0lmj1C62HDm2OVgWW+6va/W1TpzH9c
	 V7Mi71fiXLpQlAdRsMbaRh/xyhyyjnMmS2X5G7rojyR9dIKbeOOz13caKYleTxQ6Eo4IF
	 HqcLtnB/uG8pJn/LQ8dgRm6Ecpjm2OmBizfsGP1WpX1+8zGsORfHfZ7N6aVeq8d8DDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dmpr0MJJ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B23606A31F
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dmpr0MJJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6FD0DC07281;
	Tue, 15 Dec 2026 16:26:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF2A660080;
	Tue, 15 Dec 2026 16:26:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72502103C1D32;
	Tue, 15 Dec 2026 17:26:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797351964; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Qb4Znvq+rSh26dOrexV5cqJ7Kc6ZYhXXUdaXCVODv7U=;
	b=dmpr0MJJnoOhsa5WjZnf3TjqTG4kO6h1pmS71Wgg9513gtvM5VJaihBl0FvQyAtKOhhbOo
	wyinwgjSOPwJ8u029y/6j9Y8U5DQbYAD5VxQWbUUumoPLnUUHv9r0R+tKJnLzdZTuQ+XF6
	lB+HUCn9asR3jtykeDtM7qd9fk4VbGAPq6AM22UpWb81s/ceHvmtLqaknAscyDPrs67ALc
	rN+uLWAkd9fY3DDtCDKA+CBOk1dj1LSEhdbULs0edHxWrZhPMzgR/CK3EIfYQcFQuUmKEJ
	3Ubux7X81mmDee94fmFVagN3jO2VcoCTEu4b7djbSfvGJp8yyBJdr6GiwJkU5A==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Tue, 15 Dec 2026 17:25:42 +0100
Subject: [PATCH v6 3/6] watchdog: w83627hf_wdt: Move register offsets into
 driver data
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-w83627hf_wdt-improvements-v6-3-5c8f4498d1aa@bootlin.com>
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
In-Reply-To: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>, linux-watchdog@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797351947; l=7671;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=e2HAenA35Ffe25k5sj5A5CP7ot6qK1y6V10M47jfzV4=;
 b=lsJpg0na6lUPYgHlCpjdMX0vEbWpB2Y2+wKT1lALHuriH1iLsuqF7oYurj8dbXzCAiCY6+cfN
 cGh3jBHpZmlCR4nlvwmvPB6I24WT+aCimuKyg5aTOpdRD78NfnGiK4F
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Register offsets for the watchdog timer, control, and status registers
differ across Super I/O chip variants. Store them in the driver data
instead of global variables.

Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/watchdog/w83627hf_wdt.c | 93 ++++++++++++++++++++++++++---------------
 1 file changed, 59 insertions(+), 34 deletions(-)

diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_wdt.c
index db35b5a92fc4..961c13816132 100644
--- a/drivers/watchdog/w83627hf_wdt.c
+++ b/drivers/watchdog/w83627hf_wdt.c
@@ -43,9 +43,6 @@
 #define WATCHDOG_TIMEOUT 60		/* 60 sec default timeout */
 
 static int wdt_io;
-static int cr_wdt_timeout;	/* WDT timeout register */
-static int cr_wdt_control;	/* WDT control register */
-static int cr_wdt_csr;		/* WDT control & status register */
 static int wdt_cfg_enter = 0x87;/* key to unlock configuration space */
 static int wdt_cfg_leave = 0xAA;/* key to lock configuration space */
 
@@ -131,9 +128,16 @@ MODULE_PARM_DESC(early_disable, "Disable watchdog at boot time (default=0)");
 #define WDT_CTRL_RISING_EDGE_KBD_RESET	BIT(2)
 #define WDT_CTRL_MINUTE_MODE		BIT(3)
 
+struct w83627hf_reg {
+	int timeout;
+	int control;
+	int csr;
+};
+
 struct w83627hf_data {
 	struct watchdog_device wdd;
 	struct watchdog_info info;
+	const struct w83627hf_reg *reg;
 };
 
 static void superio_outb(int reg, int val)
@@ -172,6 +176,7 @@ static void superio_exit(void)
 
 static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
 {
+	struct w83627hf_data *data = watchdog_get_drvdata(wdog);
 	int ret;
 	unsigned char t;
 
@@ -211,10 +216,10 @@ static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
 	case w83627dhg_p:
 		t = superio_inb(0x2D) & ~0x01; /* PIN77 -> WDT0# */
 		superio_outb(0x2D, t); /* set GPIO5 to WDT0 */
-		t = superio_inb(cr_wdt_control);
+		t = superio_inb(data->reg->control);
 		t |= 0x02;	/* enable the WDTO# output low pulse
 				 * to the KBRST# pin */
-		superio_outb(cr_wdt_control, t);
+		superio_outb(data->reg->control, t);
 		break;
 	case w83637hf:
 		break;
@@ -243,46 +248,47 @@ static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
 		 * Don't touch its configuration, and hope the BIOS
 		 * does the right thing.
 		 */
-		t = superio_inb(cr_wdt_control);
+		t = superio_inb(data->reg->control);
 		t |= 0x02;	/* enable the WDTO# output low pulse
 				 * to the KBRST# pin */
-		superio_outb(cr_wdt_control, t);
+		superio_outb(data->reg->control, t);
 		break;
 	default:
 		break;
 	}
 
-	t = superio_inb(cr_wdt_timeout);
+	t = superio_inb(data->reg->timeout);
 	if (t != 0) {
 		if (early_disable) {
 			pr_warn("Stopping previously enabled watchdog until userland kicks in\n");
-			superio_outb(cr_wdt_timeout, 0);
+			superio_outb(data->reg->timeout, 0);
 		} else {
 			pr_info("Watchdog already running. Resetting timeout to %d sec\n",
 				wdog->timeout);
-			superio_outb(cr_wdt_timeout, wdog->timeout);
+			superio_outb(data->reg->timeout, wdog->timeout);
 			set_bit(WDOG_HW_RUNNING, &wdog->status);
 		}
 	}
 
-	t = superio_inb(cr_wdt_control) &
+	t = superio_inb(data->reg->control) &
 	    ~(WDT_CTRL_MINUTE_MODE | WDT_CTRL_RISING_EDGE_KBD_RESET);
-	superio_outb(cr_wdt_control, t);
+	superio_outb(data->reg->control, t);
 
-	t = superio_inb(cr_wdt_csr);
+	t = superio_inb(data->reg->csr);
 	if (t & WDT_CSR_STATUS)
 		wdog->bootstatus |= WDIOF_CARDRESET;
 
 	t &= ~(WDT_CSR_STATUS | WDT_CSR_KBD_INT_RESET | WDT_CSR_MOUSE_INT_RESET);
-	superio_outb(cr_wdt_csr, t);
+	superio_outb(data->reg->csr, t);
 
 	superio_exit();
 
 	return 0;
 }
 
-static int wdt_set_time(unsigned int timeout)
+static int wdt_set_time(struct watchdog_device *wdog, unsigned int timeout)
 {
+	struct w83627hf_data *data = watchdog_get_drvdata(wdog);
 	int ret;
 
 	ret = superio_enter();
@@ -290,7 +296,7 @@ static int wdt_set_time(unsigned int timeout)
 		return ret;
 
 	superio_select(W83627HF_LD_WDT);
-	superio_outb(cr_wdt_timeout, timeout);
+	superio_outb(data->reg->timeout, timeout);
 	superio_exit();
 
 	return 0;
@@ -298,12 +304,12 @@ static int wdt_set_time(unsigned int timeout)
 
 static int wdt_start(struct watchdog_device *wdog)
 {
-	return wdt_set_time(wdog->timeout);
+	return wdt_set_time(wdog, wdog->timeout);
 }
 
 static int wdt_stop(struct watchdog_device *wdog)
 {
-	return wdt_set_time(0);
+	return wdt_set_time(wdog, 0);
 }
 
 static int wdt_set_timeout(struct watchdog_device *wdog, unsigned int timeout)
@@ -315,6 +321,7 @@ static int wdt_set_timeout(struct watchdog_device *wdog, unsigned int timeout)
 
 static unsigned int wdt_get_time(struct watchdog_device *wdog)
 {
+	struct w83627hf_data *data = watchdog_get_drvdata(wdog);
 	unsigned int timeleft;
 	int ret;
 
@@ -323,7 +330,7 @@ static unsigned int wdt_get_time(struct watchdog_device *wdog)
 		return 0;
 
 	superio_select(W83627HF_LD_WDT);
-	timeleft = superio_inb(cr_wdt_timeout);
+	timeleft = superio_inb(data->reg->timeout);
 	superio_exit();
 
 	return timeleft;
@@ -351,10 +358,6 @@ static int wdt_find(int addr)
 	u8 val;
 	int ret;
 
-	cr_wdt_timeout = W83627HF_WDT_TIMEOUT;
-	cr_wdt_control = W83627HF_WDT_CONTROL;
-	cr_wdt_csr = W836X7HF_WDT_CSR;
-
 	ret = superio_enter();
 	if (ret)
 		return ret;
@@ -369,13 +372,9 @@ static int wdt_find(int addr)
 		break;
 	case W83697HF_ID:
 		ret = w83697hf;
-		cr_wdt_timeout = W83697HF_WDT_TIMEOUT;
-		cr_wdt_control = W83697HF_WDT_CONTROL;
 		break;
 	case W83697UG_ID:
 		ret = w83697ug;
-		cr_wdt_timeout = W83697HF_WDT_TIMEOUT;
-		cr_wdt_control = W83697HF_WDT_CONTROL;
 		break;
 	case W83637HF_ID:
 		ret = w83637hf;
@@ -430,9 +429,6 @@ static int wdt_find(int addr)
 		break;
 	case NCT6102_ID:
 		ret = nct6102;
-		cr_wdt_timeout = NCT6102D_WDT_TIMEOUT;
-		cr_wdt_control = NCT6102D_WDT_CONTROL;
-		cr_wdt_csr = NCT6102D_WDT_CSR;
 		break;
 	case NCT6116_ID:
 		val = superio_inb(SIO_REG_DEVID + 1);
@@ -440,10 +436,6 @@ static int wdt_find(int addr)
 			ret = nct6126;
 		else
 			ret = nct6116;
-
-		cr_wdt_timeout = NCT6102D_WDT_TIMEOUT;
-		cr_wdt_control = NCT6102D_WDT_CONTROL;
-		cr_wdt_csr = NCT6102D_WDT_CSR;
 		break;
 	case 0xff:
 		ret = -ENODEV;
@@ -457,6 +449,24 @@ static int wdt_find(int addr)
 	return ret;
 }
 
+static const struct w83627hf_reg w83627hf_default_regs = {
+	.timeout = W83627HF_WDT_TIMEOUT,
+	.control = W83627HF_WDT_CONTROL,
+	.csr = W836X7HF_WDT_CSR
+};
+
+static const struct w83627hf_reg w83627hf_nct61xx_regs = {
+	.timeout = NCT6102D_WDT_TIMEOUT,
+	.control = NCT6102D_WDT_CONTROL,
+	.csr = NCT6102D_WDT_CSR
+};
+
+static const struct w83627hf_reg w83627hf_w83697xx_regs = {
+	.timeout = W83697HF_WDT_TIMEOUT,
+	.control = W83697HF_WDT_CONTROL,
+	.csr = W836X7HF_WDT_CSR
+};
+
 static int wdt_probe(struct platform_device *pdev)
 {
 	const struct platform_device_id *id = platform_get_device_id(pdev);
@@ -490,6 +500,21 @@ static int wdt_probe(struct platform_device *pdev)
 	wdd->min_timeout = 1;
 	wdd->max_timeout = 255;
 
+	switch (chip) {
+	case nct6102:
+	case nct6116:
+	case nct6126:
+		data->reg = &w83627hf_nct61xx_regs;
+		break;
+	case w83697hf:
+	case w83697ug:
+		data->reg = &w83627hf_w83697xx_regs;
+		break;
+	default:
+		data->reg = &w83627hf_default_regs;
+		break;
+	}
+
 	watchdog_set_drvdata(wdd, data);
 	watchdog_init_timeout(wdd, timeout, NULL);
 	watchdog_set_nowayout(wdd, nowayout);

-- 
2.56.1

