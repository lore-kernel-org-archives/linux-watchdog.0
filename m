Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798616143;
	b=dpKxn6cNbJcrW6qAVI84zW7I8awl5Zif9zOOdJfvRQLy9/ISu1BTsYOJjHyVfFUpAsPn
	 EL60fCaPhMETh8Tbm6uzgKr1vSCFAJlhS3KHiZZwccv/u25tA3oVviIFKmD58bLd6Ip6A
	 KG13noFBuQTt+zymvYtC42kYz+39z/WjJXxckvx4vaJwXJcly8SO8DAUJztSIjm+O1blw
	 PfN6Hu6arqz9cpTubyxjT0fpPRFmZKxcudc8N0iBrhII82ijXtI4gmXhC91iHACg8EWH5
	 +ei/rnSx1gP/mIGtDNh2Ui442wl1B61fmCvlVcJqtBSwSka9uMNuybJMMXG61ewtSFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616143;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l2HB/hmkgRoR9fmY9zft5qjmzFm934VUui/HQ1Q5BgI=;
	b=Uf+I8wUlRm4rFU9FQ2+g7rM4TRxTzGg8CK7dCrfq9JGl9OnjzPr5OlNiA51i+G+EuUPd
	 HbX2JIgY3FkpybhwvXSP86dBZwD1+V4jEYXLM9lWM1iXcPf2SYjDsRGI+GuIIKTSENATS
	 x5jJCh8Ts1E780K3u8yB7m1NZS4PDFyxump23BAADui0PVGP9SModTEPq5as5iYyarjNt
	 oT+YSbq98uMazf+yv+pJCVebpirEbuDiY2EKO4NavQejUY2VqlVOXL5ImyjfaD1F2fiXo
	 tbYpyZ5lJYGIhaPiCjwkgiQrMY3XCFVnw66tS2YqVIwHEF+zFtn5fAaDAU/c1TSruJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP6lhhrw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07CF606A684;
	Wed, 30 Dec 2026 07:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP6lhhrw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798616142;
	b=bb80z/wpNJOk8pKJQRfrAtqg8C5bJQsSfo+x8dvRY5fn4/2uv0kpgH1cwTcDdLRNrxUb
	 cY3WBcZRMDZ4J1fEtnjzqxVLe2ZbUlU/wZ/1rb5bOn60cSHAfKUc9L1sE43TFLFnQsKev
	 1gJ9k8qolY3GdPLOef8gVBt4rs4RJJ/BdN4fKr6LRTHAtymY48q0u5FNyv6Lvrv2XTTzz
	 BnAl4uLPZgWmLfe+91q2HEbiqsxNFSJNEvP78Q9W/p4Ah1M2kR7Xpe7IdVbGr6af2iLBG
	 0WlGzc4tfKKpet29GUxmGTAq/kK8J9sdIygRvownDRQX5B4RSVPtVWlhS+UnZhHOHjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798616142;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l2HB/hmkgRoR9fmY9zft5qjmzFm934VUui/HQ1Q5BgI=;
	b=X5bhfeK4GMTf8G7Xeu5863qnMiSe44sVL4MWHEatXVCCWlVBR2mUxL/iqvo7y9hSzRMU
	 7rfzqGslajAsDGk+884R5st2591TbmevQ7X7yAIqVygQUwoTn2TQ06Bl/PyvMS2FoQVT0
	 1whBLwDFb4hbpSABCj5HPc40PcVir5pWb4HlsRRMf18pV12mFGke3yoQoEBL7X0n9hwXN
	 d/9taMMnl8wSp4g8gz0mq7QBA+vF+G+M4SWvLRjvvU9H4BAr1m0fScNrgW/cGD9aG+YOu
	 OafMPmh8x6m7IqPaZ6caDytdiwFk1kVZZBMQa/tOud7tau1OlQm4nGI+mvnKCcAxmEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECC171F000D9;
	Wed, 30 Dec 2026 07:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616142;
	bh=l2HB/hmkgRoR9fmY9zft5qjmzFm934VUui/HQ1Q5BgI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LP6lhhrwNsUAIMv2M+vz37dciJCiMv+TkvzqFglTeFMKNu5ycsccXBX2egeQcgH2h
	 ZPf+KS3ACFacUse3GGTWutT8gubNV+GSAhcINHmuZ+tn+HTVpp1K2vFJtdn+0Z6ee5
	 AOJR1uKU4v+Nnz35e2Oexj1pWWHqe1PtzpUMblfiOBiFnBG2QVE4WB7D/wosCPtddi
	 mwZmRre/f+XwHyiiSdBm7+ca7TIK8JemkkK01wjEVWwoJXVs9ioHjnwdxaBbwGNcSZ
	 PnlwmbV9E3w3sQ0zoyOuLfAlt6StydyovhcDUO+hTNpjO3yXWE4a+aATPTDhZ+mevt
	 DyRifxspasrZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7887858A3B;
	Wed, 30 Dec 2026 07:35:41 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 29 Dec 2026 22:11:51 +0000
Subject: [PATCH v6 2/2] watchdog: gpio: Support reset-enable GPIOs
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
Message-Id: <20261229-gpio-wdt-enable-gpios-v6-2-7a3db5772973@wizle.tech>
References: <20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech>
In-Reply-To: <20261229-gpio-wdt-enable-gpios-v6-0-7a3db5772973@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798616138; l=8876;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=TCPsREvl5jAqrGrh7G/de6W4Up68+VhtJ9L4yPmRr1M=;
 b=qV0Z+I0XV47SoLlc67obcD0wVmeTt2e74Tbg0BJkfXBPrFp0r2K8/eSzJay6gtSb5y5TVfm4e
 PfAlimRpwAFCnrmKDGQgtp0KPwKIyoBmlIrpkW0g126ro0DM1MsrdAE
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Assert the optional reset-enable-gpios once the watchdog is fed, and
deassert them before it stops. start() asserts them after its first
feed. A watchdog that runs from probe on, started there or taken over
from the bootloader, keeps the state of these lines until the first ping
of the core, as its registration may be deferred and nothing feeds it
before. With watchdog.handle_boot_enabled=0, it is thus enabled once
user space opens it.

The reboot notifier stops the watchdog without the lock of the core
while a ping may be pending. A driver lock serialises the operations,
and a ping after the stop neither feeds nor enables the watchdog.

Check the errors of the GPIO calls, so that the lines are asserted only
for a watchdog that is really fed. If start() cannot assert all of them,
it deasserts the others and disables the watchdog again. Do not set
WDOG_HW_RUNNING in start(), so that a failed start() does not leave it
set.

If the lines cannot be deasserted, the watchdog has to be fed on.
watchdog_stop() clears WDOG_HW_RUNNING before it calls stop(), and
clears WDOG_ACTIVE and updates its worker only if stop() returns 0. If
stop() returned the error, the core would feed the watchdog only until
its timeout expires, and the system would reset. So log the error, feed
the watchdog, set WDOG_HW_RUNNING and return 0: the core then keeps
feeding it, as it does with always-running, and the next ping asserts
all of the lines again.

If the registration fails, disable a watchdog started in probe(), as
nothing would feed it.

On the TP-Link SG2218 switch (RTL8382M), the GPIO controller registers
seconds before gpio_wdt probes, after the switch and its PHYs. A
gpio-hog would arm the TPV706 there long before its first ping.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/watchdog/gpio_wdt.c | 171 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 155 insertions(+), 16 deletions(-)

diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
index 4f4f9e9a7..0109d8a3b 100644
--- a/drivers/watchdog/gpio_wdt.c
+++ b/drivers/watchdog/gpio_wdt.c
@@ -9,6 +9,7 @@
 #include <linux/err.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/stringify.h>
@@ -31,12 +32,54 @@ enum {
 struct gpio_wdt_priv {
 	struct gpio_desc	*gpiod;
 	struct gpio_desc	*reset_from_wdt;
+	struct gpio_descs	*reset_enable;
+	struct mutex		lock;	/* the reboot notifier stops without the core's lock */
+	bool			running;
+	bool			reset_enabled;
 	bool			state;
 	bool			always_running;
 	unsigned int		hw_algo;
 	struct watchdog_device	wdd;
 };
 
+static int gpio_wdt_set_reset_enable(struct gpio_wdt_priv *priv, bool value)
+{
+	struct gpio_descs *lines = priv->reset_enable;
+	unsigned int i;
+	int err, ret = 0;
+
+	if (!lines)
+		return 0;
+
+	if (value) {
+		for (i = 0; i < lines->ndescs; i++) {
+			ret = gpiod_direction_output(lines->desc[i], 1);
+			if (ret)
+				goto err_deassert;
+		}
+		priv->reset_enabled = true;
+		return 0;
+	}
+
+	/* Even if a line fails, the next ping has to assert all of them again */
+	priv->reset_enabled = false;
+
+	/* Drive all lines even if one fails, and report the first error */
+	for (i = 0; i < lines->ndescs; i++) {
+		err = gpiod_direction_output(lines->desc[i], 0);
+		if (err && !ret)
+			ret = err;
+	}
+
+	return ret;
+
+err_deassert:
+	while (i--)
+		gpiod_direction_output(lines->desc[i], 0);
+
+	return ret;
+}
+
 static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
 {
 	/* Eternal ping */
@@ -47,62 +90,138 @@ static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
 		gpiod_direction_input(priv->gpiod);
 }
 
-static int gpio_wdt_ping(struct watchdog_device *wdd)
+static int gpio_wdt_feed(struct gpio_wdt_priv *priv)
 {
-	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
+	int ret;
 
 	switch (priv->hw_algo) {
 	case HW_ALGO_TOGGLE:
 		/* Toggle output pin */
+		ret = gpiod_set_value_cansleep(priv->gpiod, !priv->state);
+		if (ret)
+			return ret;
 		priv->state = !priv->state;
-		gpiod_set_value_cansleep(priv->gpiod, priv->state);
 		break;
 	case HW_ALGO_LEVEL:
 		/* Pulse */
-		gpiod_set_value_cansleep(priv->gpiod, 1);
+		ret = gpiod_set_value_cansleep(priv->gpiod, 1);
+		if (ret)
+			return ret;
 		udelay(1);
-		gpiod_set_value_cansleep(priv->gpiod, 0);
-		break;
+		return gpiod_set_value_cansleep(priv->gpiod, 0);
 	}
 	return 0;
 }
 
-static int gpio_wdt_start(struct watchdog_device *wdd)
+static int gpio_wdt_ping(struct watchdog_device *wdd)
 {
 	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	/* The reboot notifier may have stopped the watchdog under a pending ping */
+	if (!priv->running)
+		return 0;
+
+	ret = gpio_wdt_feed(priv);
+	if (ret)
+		return ret;
+
+	/* A watchdog running since probe is enabled once the core feeds it */
+	if (!priv->reset_enabled)
+		return gpio_wdt_set_reset_enable(priv, true);
+
+	return 0;
+}
+
+static int gpio_wdt_run(struct gpio_wdt_priv *priv)
+{
+	int ret;
 
 	priv->state = 0;
-	gpiod_direction_output(priv->gpiod, priv->state);
+	ret = gpiod_direction_output(priv->gpiod, priv->state);
+	if (ret)
+		return ret;
 
-	set_bit(WDOG_HW_RUNNING, &wdd->status);
+	ret = gpio_wdt_feed(priv);
+	if (ret) {
+		gpio_wdt_disable(priv);
+		return ret;
+	}
 
-	return gpio_wdt_ping(wdd);
+	priv->running = true;
+
+	return 0;
+}
+
+static int gpio_wdt_start(struct watchdog_device *wdd)
+{
+	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
+	int ret;
+
+	guard(mutex)(&priv->lock);
+
+	ret = gpio_wdt_run(priv);
+	if (ret)
+		return ret;
+
+	ret = gpio_wdt_set_reset_enable(priv, true);
+	if (ret) {
+		priv->running = false;
+		gpio_wdt_disable(priv);
+	}
+
+	return ret;
 }
 
 /* Take over a running watchdog without changing the GPIO level */
 static int gpio_wdt_adopt(struct gpio_wdt_priv *priv)
 {
 	int level = gpiod_get_value_cansleep(priv->gpiod);
+	int ret;
 
 	if (level < 0)
 		return level;
 
 	priv->state = level;
+	ret = gpiod_direction_output(priv->gpiod, priv->state);
+	if (ret)
+		return ret;
+
+	priv->running = true;
 	set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
 
-	return gpiod_direction_output(priv->gpiod, priv->state);
+	return 0;
 }
 
 static int gpio_wdt_stop(struct watchdog_device *wdd)
 {
 	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
+	int ret;
 
-	if (!priv->always_running) {
-		gpio_wdt_disable(priv);
-	} else {
+	guard(mutex)(&priv->lock);
+
+	if (priv->always_running) {
+		set_bit(WDOG_HW_RUNNING, &wdd->status);
+		return 0;
+	}
+
+	/*
+	 * The core has cleared WDOG_HW_RUNNING, and after an error it would feed
+	 * the watchdog only until the timeout. Feed it now and keep it running.
+	 */
+	ret = gpio_wdt_set_reset_enable(priv, false);
+	if (ret) {
+		dev_err(wdd->parent, "cannot deassert the reset-enable GPIOs: %d\n", ret);
+		gpio_wdt_feed(priv);
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
+		return 0;
 	}
 
+	priv->running = false;
+	gpio_wdt_disable(priv);
+
 	return 0;
 }
 
@@ -171,6 +290,14 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 		priv->wdd.bootstatus = val ? WDIOF_CARDRESET : 0;
 	}
 
+	/* A running watchdog keeps the state of these lines until it is fed */
+	priv->reset_enable = devm_gpiod_get_array_optional(dev, "reset-enable",
+							   priv->always_running ?
+							   GPIOD_ASIS : GPIOD_OUT_LOW);
+	if (IS_ERR(priv->reset_enable))
+		return dev_err_probe(dev, PTR_ERR(priv->reset_enable),
+				     "failed to get reset-enable-gpios\n");
+
 	ret = device_property_read_u32(dev, "hw_margin_ms", &hw_margin);
 	if (ret)
 		return ret;
@@ -188,6 +315,10 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 			return -EINVAL;
 	}
 
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
 	watchdog_set_drvdata(&priv->wdd, priv);
 
 	priv->wdd.info		= &gpio_wdt_ident;
@@ -207,10 +338,18 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 	} else if (priv->always_running) {
-		gpio_wdt_start(&priv->wdd);
+		/* Not enabled before the core feeds it, as registration may be deferred */
+		ret = gpio_wdt_run(priv);
+		if (ret)
+			return ret;
+		set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
 	}
 
-	return devm_watchdog_register_device(dev, &priv->wdd);
+	ret = devm_watchdog_register_device(dev, &priv->wdd);
+	if (ret && priv->always_running && !adopt)
+		gpio_wdt_disable(priv);
+
+	return ret;
 }
 
 static const struct of_device_id gpio_wdt_dt_ids[] = {

-- 
2.47.3


