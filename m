Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797153556;
	b=Ua2Fie+V9n29z/bHmMUR0So3Ainfbp/8GGBJkNNURWVDwshux1Mnfuqcu1tcup9BEgOS
	 RIKjMEHyBrAO3QkV5E+maUCINc8Bd0Ba4p6LThcJ1p271czIllOYMm+OTGCrQliGZ1+ay
	 9F+q8FvjY79t9h14dhsVB5NazM2sgtb/hfqzm0cc1GVgSVned6mbtrMkv4E7Q+lEqjpk5
	 nqlTlq0ZDXMybF/NJ3t7vqeUZzsW9smbZrG+7m1aTBipxTIP7gcCxIE3RzwoTuc938vkz
	 X8U2SIeAgOez2CpdNZ2KTh1Ulba63q/91avzBwOaShOKf5tQi39iQLsWQPyUpX3UDrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cN2bbnASFJ4/RS30/1cw/X992BQu+CehphQQnnPXJLs=;
	b=q99LYT4MdFz6YDIjfaLtt3Ybic75N4NMfv1aLgfiBx8tNDSKKhW5XZQBc1ThUUtm2qIk
	 bmpbAH++0TJ1uO281g9BL+0Bd5rLkpH71G46Ys+CXErbbrEvt3vovRQQ+J4oY9L3H9ZlV
	 +haeV3qRfqYRMndiDiWg/HVKIaPpu8cwVuKIBtr0KZfMPcC2rRXLcisWdXXBRgEsnl2Hz
	 fzjFXJuVJJDLayAt6TyHkOsFkkV86lBfZVWqnkNKz9WdIU6MuWcfZ/iA0eEmU4cQHpiwG
	 lDgSKOAWo8y/FI3SjKWbuMF9yv+8HzdCpjG5aZ26eNi83daP+lyQ4UcniXtfmzofeqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fssUGZcH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1314606A33C;
	Sun, 13 Dec 2026 09:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fssUGZcH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797153556;
	b=MMt8Y6TOTkyKgrwJwIf9QyAGSkEZ6FK0XRJJ+QRlUUF2aLxf4sSbNDt9avROxev4edfN
	 MiISSvKgCnegYnnkmDEAgdSw01kRbhs5aSgtk25Zkvw+JgUpKaAjLNo6zEGGiPbpIqiB1
	 OdM5RVoE0nq0W0Hg+sWK7MMaGQKePupwEvPrDHTlO4NIhiZwMRWcPoNunChOHyWgZCW32
	 j5Nep86TyQFSSG5yljgQbqrRrGcegfFEQOk/cqgb4oBon2bG7haaukOyjWDBXkCOHya6r
	 veODCVrHOxjvKD8gz9C5CAZbPYOaqDMyDrfa8alYn87d4jLd/BGl25hpDbMu6sDpz9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797153556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cN2bbnASFJ4/RS30/1cw/X992BQu+CehphQQnnPXJLs=;
	b=3aQUDEiNcBve1yIFm2N1RYtEYS/BLyVb/YJdfhactdr947hFFwEbrqiv5X9LNcMVUcp+
	 5HHzdlO8XphAMVApohMrJaKrMQYxDUUa7tS312G4AgMVkS8oI4TyFtml/zwQYqOiX0kDC
	 vdRRaJ1cP0mJTvPM5kNbXeUJZ9Zh+alA0YtaYUnkffpkn3nV2rBIAgGysWY/2PEWhr5Ch
	 oCA3xaX+FDcAxeehNS9ugvjfNIhy6XyBrJEVJXWQj5kkMyLdGsQjhXtBYG0kh5no/JbnI
	 q2b/cvtEFY1b1LUSjeLw1deC/TgWEzGHidKzGv2leadvfIxCJgTUK/94X6qh699AKAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 893A31F00936;
	Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153556;
	bh=cN2bbnASFJ4/RS30/1cw/X992BQu+CehphQQnnPXJLs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fssUGZcHIfZVgBLBZdKk0gUnxg2sldbQ7QcH1jiwwYVlSPm3SujyrEBgrasy68+bo
	 WQ4Mdi5S+XZnbogXu4DQssEVgaKJuk7jIBNbesY2XnBcg0yy2hKlpU/oOoKdeIB08A
	 8x6zJGCtlaMreRF8pbusHq0VpC4Us5zRPsGH+u7IhLNmqDJ+1AjKYmTD0v2J0wngyI
	 5fWktCU74w8V/h0G6vT75i37Yxl6bOgOhpAlfRHTjDXlL+t5cixnPMhM1qbbd8Yy6O
	 VvDVRJKIA7Urq2spTj7HvKh2ouxPhpT/lya64gwXoUNlwdzEg4GNXhuITPCO2ol32Q
	 HL2S0yzIYISIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14DFC53417;
	Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sun, 13 Dec 2026 09:19:13 +0000
Subject: [PATCH v3 2/2] watchdog: gpio: Support enable GPIOs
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
Message-Id: <20261213-gpio-wdt-enable-gpios-v3-2-bed05f98a94c@wizle.tech>
References: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
In-Reply-To: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Robert Marko <robert.marko@sartura.hr>
Cc: Bartosz Golaszewski <brgl@bgdev.pl>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797153553; l=6090;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=6VHH8bsDKz30pf78O0CMq5XioP2qMewKMqqqpEvGsIo=;
 b=Ot5wQdNWieWmObdPGfDbP+U0BYhwWdvWKj8cYmxjERaFa5FEdqyuJAiKKMaBNNVvYczkst1jl
 GJJFOax/TX5AI8T9g2HH/oS2cPdmzuQ3gsKjGvw6U7KgfHNyVlHEnob
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Assert the optional enable-gpios from the pings of the watchdog core
and deassert them before the watchdog stops. Neither start() nor the
probe asserts them, so a watchdog started at probe, possibly well
before its deferred registration, is enabled only once the core feeds
it, and not at all if the registration fails. A watchdog taken over
from the bootloader keeps the state of its enable lines until then.

The reboot notifier stops the watchdog without the lock of the core
while a ping may be pending. A driver lock serialises the operations,
and a ping after the stop neither feeds nor enables the watchdog. If
the enable lines cannot be deasserted, stop() fails and the core keeps
feeding the watchdog.

On the TP-Link SG2218 switch (RTL8382M), the GPIO controller registers
seconds before gpio_wdt probes, after the switch and its PHYs. A
gpio-hog would arm the TPV706 there long before its first ping.

Tested on the SG2218, on a 6.18 backport. With always-running, it boots
and reboots normally; unbinding the driver resets the board within 3 s,
and so does a kernel panic with panic reboot disabled. Without it, the
enable lines are asserted only while the watchdog is fed from user
space. After a magic close they are deasserted and the board runs on
unfed; unbinding the stopped watchdog does not reset it, and a reboot
while it is fed goes through.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/watchdog/gpio_wdt.c | 76 ++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 68 insertions(+), 8 deletions(-)

diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
index 4f4f9e9a7031..b31fe903adf4 100644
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
@@ -30,13 +31,33 @@ enum {
 
 struct gpio_wdt_priv {
 	struct gpio_desc	*gpiod;
+	struct gpio_descs	*enable;
 	struct gpio_desc	*reset_from_wdt;
+	struct mutex		lock;	/* the reboot notifier stops without the core's lock */
+	bool			running;
 	bool			state;
 	bool			always_running;
 	unsigned int		hw_algo;
 	struct watchdog_device	wdd;
 };
 
+static int gpio_wdt_set_enable(struct gpio_wdt_priv *priv, int value)
+{
+	int err, ret = 0;
+
+	if (!priv->enable)
+		return 0;
+
+	/* Drive all lines even if one fails, and report the first error */
+	for (unsigned int i = 0; i < priv->enable->ndescs; i++) {
+		err = gpiod_direction_output(priv->enable->desc[i], value);
+		if (err && !ret)
+			ret = err;
+	}
+
+	return ret;
+}
+
 static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
 {
 	/* Eternal ping */
@@ -47,10 +68,8 @@ static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
 		gpiod_direction_input(priv->gpiod);
 }
 
-static int gpio_wdt_ping(struct watchdog_device *wdd)
+static void gpio_wdt_feed(struct gpio_wdt_priv *priv)
 {
-	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
-
 	switch (priv->hw_algo) {
 	case HW_ALGO_TOGGLE:
 		/* Toggle output pin */
@@ -64,19 +83,38 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
 		gpiod_set_value_cansleep(priv->gpiod, 0);
 		break;
 	}
-	return 0;
+}
+
+static int gpio_wdt_ping(struct watchdog_device *wdd)
+{
+	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
+
+	guard(mutex)(&priv->lock);
+
+	/* The reboot notifier may have stopped the watchdog under a pending ping */
+	if (!priv->running)
+		return 0;
+
+	gpio_wdt_feed(priv);
+
+	/* Enable the watchdog only from a ping of the core, which goes on feeding it */
+	return gpio_wdt_set_enable(priv, 1);
 }
 
 static int gpio_wdt_start(struct watchdog_device *wdd)
 {
 	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
 
+	guard(mutex)(&priv->lock);
+
 	priv->state = 0;
 	gpiod_direction_output(priv->gpiod, priv->state);
+	gpio_wdt_feed(priv);
+	priv->running = true;
 
 	set_bit(WDOG_HW_RUNNING, &wdd->status);
 
-	return gpio_wdt_ping(wdd);
+	return 0;
 }
 
 /* Take over a running watchdog without changing the GPIO level */
@@ -88,6 +126,7 @@ static int gpio_wdt_adopt(struct gpio_wdt_priv *priv)
 		return level;
 
 	priv->state = level;
+	priv->running = true;
 	set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
 
 	return gpiod_direction_output(priv->gpiod, priv->state);
@@ -96,13 +135,23 @@ static int gpio_wdt_adopt(struct gpio_wdt_priv *priv)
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
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
+		return 0;
 	}
 
+	/* A watchdog that cannot be disabled has to be fed on */
+	ret = gpio_wdt_set_enable(priv, 0);
+	if (ret)
+		return ret;
+
+	priv->running = false;
+	gpio_wdt_disable(priv);
+
 	return 0;
 }
 
@@ -157,6 +206,13 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->gpiod))
 		return PTR_ERR(priv->gpiod);
 
+	/* A watchdog taken over from the bootloader keeps its enable state */
+	priv->enable = devm_gpiod_get_array_optional(dev, "enable",
+						     adopt ? GPIOD_ASIS : GPIOD_OUT_LOW);
+	if (IS_ERR(priv->enable))
+		return dev_err_probe(dev, PTR_ERR(priv->enable),
+				     "failed to get enable-gpios\n");
+
 	priv->reset_from_wdt = devm_gpiod_get_optional(dev, "reset-from-wdt", GPIOD_IN);
 	if (IS_ERR(priv->reset_from_wdt))
 		return dev_err_probe(dev, PTR_ERR(priv->reset_from_wdt),
@@ -188,6 +244,10 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 			return -EINVAL;
 	}
 
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
 	watchdog_set_drvdata(&priv->wdd, priv);
 
 	priv->wdd.info		= &gpio_wdt_ident;

-- 
2.39.5


