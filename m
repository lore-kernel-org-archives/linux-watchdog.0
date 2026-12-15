Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309263;
	b=PcSCF80Pwj0u+CpL08pxeLTQhGaXiDWGP3tixmuR2vMTNoLOP0AdqgbL3ntgvU3wJiS3
	 Kk4xzY/H02OykfCZD6Z6YzA8fGGEmMqOdPU1G2hLzMkz5dydGL0rvrZV69bUEYEt8keR6
	 1Bi10NNFReHxAsj/jZwO0EaBCOICWMT2FROBPNBi7m1JsFDswg5X6JEzou2p5621d5obF
	 b/S7qIs2SH0OSOdwUQ+LzMdYBsloqDDuYwUj34l53R7B7K6ZWHDMXi+cXumW5cM+XCs/V
	 BgyLcxaK51M5cvslrHhVN6kuUt/IBxMEcyLPDGBZa+OvXPKWL/MP7QHPkJt19pGVaxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=brXuow46raKwNf0P+WFVHA42TbDS9R44cf5GLWYn6R4=;
	b=d2Gl18mdp7rP2i5qaia5fCADJawHbi5t6E9T5LnXwPxCGkgCWnlyY6mQQPgo2gIXVZDp
	 vSYCkvdjHM5SfZsD9mpKuHIPHMJCzm6hFuZPECULgWvAy3+WAhT/VrNn3owdeNOEegmE4
	 pk7EeoYTlspwTAdxFtD4lI+3eldDSZajpVNNUT8tbiZdNKA1XcfSAn7vOPtGhg8d7qyyZ
	 p+ckikMPvkgN+PuXgHZ5rFaaTYZIa5m+9h9+YcDIDJ4hQqVuJ6tZTF6eb/9WcHf3Sgxnj
	 a0klgGSRJSa28P1krv2A7HzeM+z28A8UXFmdj78l7TDpdT3jDNE5PkL6IlJnqWa8ccQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mItVxCo2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A1C606A32C;
	Tue, 15 Dec 2026 04:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mItVxCo2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797309262;
	b=mY9cY1fCMdvum1Ka0ab+rOBwVQ7zUIjTJ4n6zwXErcJNonjsqs0oowYW/cFVn/VD4WhG
	 MUjQB0Mkph9cODNw5JMDUirED+BD1B77aLtGFlQf5tjwasOHzARxg9E521AB++Ofmm6G+
	 mrvnLfLDsHZzTN4Z2Upnml/Xpw3wlFkJIQFq/87T+DMzrGV1EZ5UXFofyR4dPM2y22Ad4
	 B53ZtJhVRqBTHB2FcM0tznNqZ2mke3MXB23QOrxVQqivhIK2nwVh0iAvCOVNv5VhqVYP3
	 kbu0HRg93hpUOxd6idYED0b8Ow2+TFGubIPcTYnR+u+wkDQo1Vxx2yv3vVLvA2iNkSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797309262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=brXuow46raKwNf0P+WFVHA42TbDS9R44cf5GLWYn6R4=;
	b=KHrajTzfELpBm8ThHjFeipgnaUEujkxrm08GT7lNQTLq2oQrzOi8Q6qDa9IXfBvXqC7p
	 SsHMIe9YyhrLc4wVNp2hxZIjADzjKu65ZUi9L38enVrUMXAzDmAYJBUFdrJBCWfMSO9G3
	 8ofS6Wp8Qc1XSqpvO7gT8QzAbw6UkuBq0J4uYqZfSfgQEjzltaXArZjNgujgZC+cVRYmh
	 DMB+YXKT8xbmU9Yrn9gsbfXypl+SPAjL2cfkRqb1UgL2/kt4gwk93uMxW8Uc+mSO9yFEs
	 5cR7E5qKvJwLIMhY4zPu8YlOrTljSjnRsMNlQdFCIOpprOdGNnR5+lj9OQ5NaB9C5sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A7EE1F01565;
	Tue, 15 Dec 2026 04:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309262;
	bh=brXuow46raKwNf0P+WFVHA42TbDS9R44cf5GLWYn6R4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mItVxCo26Hq3SINuQDo5X2FRMe5OaTtMMRBw1u08g4nSWexAnz3Cz3TRAyUTnrNjc
	 Zq/EyNitRphzzSo/C235bQJ3Odqtf+K/qoqPUBrHxVWcJff3edy5GQ06/5XXQ5FbZC
	 lgTBgtBMq/i9dHh8SaV/roVrw0r2kmGJVVv8eWh5YRM+DpPX9z7ZROMnuzhWik0QpC
	 DeGlMVGypqDO9kp++scfurl82nJ4B5L5V1u0fWZd+A4bv4stxowgLNdCCIgsDFolU6
	 nv9xSG5KHjZqHeKL+P1EPX9g0asQ9B1iIVD4cAD7t3KEosc1PPBuYfXSIXZS8iHyis
	 h86vGw0QRMpNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A378653F81;
	Tue, 15 Dec 2026 04:34:21 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Tue, 15 Dec 2026 04:34:20 +0000
Subject: [PATCH v4 2/2] watchdog: gpio: Support enable GPIOs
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
Message-Id: <20261215-gpio-wdt-enable-gpios-v4-2-864dc3536a14@wizle.tech>
References: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
In-Reply-To: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797309259; l=6804;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=1jR9+6LozeSZqpl578M1wRuSgqsNlaxWxAvNgftWXNo=;
 b=pAXxgkNGMvY+MfOJEuqlpXmdUp3HtObxfo8OEn4J4I3JTT5BtyGLCpkT+aUIRQel1W/OHiUzo
 lFyaU8xtilBCWWjLJos+WRlu2ILzpC/oOc7rMSMfjge/kMm8j9ygJZV
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Assert the optional enable-gpios once the watchdog is fed, and deassert
them before it stops. start() asserts them after its first feed. A
watchdog that runs from probe on, started there or taken over from the
bootloader, keeps the state of its enable lines until the first ping of
the core, as its registration may be deferred and nothing feeds it
before. With watchdog.handle_boot_enabled=0, it is thus enabled once
user space opens it.

The reboot notifier stops the watchdog without the lock of the core
while a ping may be pending. A driver lock serialises the operations,
and a ping after the stop neither feeds nor enables the watchdog. If
the enable lines cannot be deasserted, stop() fails and the core keeps
feeding the watchdog.

On the TP-Link SG2218 switch (RTL8382M), the GPIO controller registers
seconds before gpio_wdt probes, after the switch and its PHYs. A
gpio-hog would arm the TPV706 there long before its first ping.

Tested on the SG2218, on a 6.18 backport. With always-running, it boots
and reboots normally; unbinding the driver resets the board within 4 s,
and so does a kernel panic with panic reboot disabled. Without it and
with a timeout of 1 s, so that the core does not ping the watchdog,
opening it asserts the enable lines and a magic close deasserts them,
after which the board runs on unfed; an open without a write resets the
board within 2 s.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/watchdog/gpio_wdt.c | 96 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 85 insertions(+), 11 deletions(-)

diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
index 4f4f9e9a7031..ba0ef84df98d 100644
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
@@ -30,13 +31,37 @@ enum {
 
 struct gpio_wdt_priv {
 	struct gpio_desc	*gpiod;
+	struct gpio_descs	*enable;
 	struct gpio_desc	*reset_from_wdt;
+	struct mutex		lock;	/* the reboot notifier stops without the core's lock */
+	bool			running;
+	bool			enabled;
 	bool			state;
 	bool			always_running;
 	unsigned int		hw_algo;
 	struct watchdog_device	wdd;
 };
 
+static int gpio_wdt_set_enable(struct gpio_wdt_priv *priv, bool value)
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
+	if (!ret)
+		priv->enabled = value;
+
+	return ret;
+}
+
 static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
 {
 	/* Eternal ping */
@@ -47,10 +72,8 @@ static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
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
@@ -64,19 +87,46 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
 		gpiod_set_value_cansleep(priv->gpiod, 0);
 		break;
 	}
-	return 0;
 }
 
-static int gpio_wdt_start(struct watchdog_device *wdd)
+static int gpio_wdt_ping(struct watchdog_device *wdd)
 {
 	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
 
+	guard(mutex)(&priv->lock);
+
+	/* The reboot notifier may have stopped the watchdog under a pending ping */
+	if (!priv->running)
+		return 0;
+
+	gpio_wdt_feed(priv);
+
+	/* A watchdog running since probe is enabled once the core feeds it */
+	if (!priv->enabled)
+		return gpio_wdt_set_enable(priv, true);
+
+	return 0;
+}
+
+static void gpio_wdt_run(struct gpio_wdt_priv *priv)
+{
 	priv->state = 0;
 	gpiod_direction_output(priv->gpiod, priv->state);
+	gpio_wdt_feed(priv);
+	priv->running = true;
+
+	set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
+}
+
+static int gpio_wdt_start(struct watchdog_device *wdd)
+{
+	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
 
-	set_bit(WDOG_HW_RUNNING, &wdd->status);
+	guard(mutex)(&priv->lock);
 
-	return gpio_wdt_ping(wdd);
+	gpio_wdt_run(priv);
+
+	return gpio_wdt_set_enable(priv, true);
 }
 
 /* Take over a running watchdog without changing the GPIO level */
@@ -88,6 +138,7 @@ static int gpio_wdt_adopt(struct gpio_wdt_priv *priv)
 		return level;
 
 	priv->state = level;
+	priv->running = true;
 	set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
 
 	return gpiod_direction_output(priv->gpiod, priv->state);
@@ -96,13 +147,23 @@ static int gpio_wdt_adopt(struct gpio_wdt_priv *priv)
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
+	ret = gpio_wdt_set_enable(priv, false);
+	if (ret)
+		return ret;
+
+	priv->running = false;
+	gpio_wdt_disable(priv);
+
 	return 0;
 }
 
@@ -157,6 +218,14 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->gpiod))
 		return PTR_ERR(priv->gpiod);
 
+	/* A running watchdog keeps its enable state until it is fed */
+	priv->enable = devm_gpiod_get_array_optional(dev, "enable",
+						     priv->always_running ?
+						     GPIOD_ASIS : GPIOD_OUT_LOW);
+	if (IS_ERR(priv->enable))
+		return dev_err_probe(dev, PTR_ERR(priv->enable),
+				     "failed to get enable-gpios\n");
+
 	priv->reset_from_wdt = devm_gpiod_get_optional(dev, "reset-from-wdt", GPIOD_IN);
 	if (IS_ERR(priv->reset_from_wdt))
 		return dev_err_probe(dev, PTR_ERR(priv->reset_from_wdt),
@@ -188,6 +257,10 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 			return -EINVAL;
 	}
 
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
 	watchdog_set_drvdata(&priv->wdd, priv);
 
 	priv->wdd.info		= &gpio_wdt_ident;
@@ -207,7 +280,8 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 	} else if (priv->always_running) {
-		gpio_wdt_start(&priv->wdd);
+		/* Not enabled before the core feeds it, as registration may be deferred */
+		gpio_wdt_run(priv);
 	}
 
 	return devm_watchdog_register_device(dev, &priv->wdd);

-- 
2.39.5


