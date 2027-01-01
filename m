Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841168;
	b=3LZCRuidWuyvADABb0kTvw2Utasef0L4EhKijEFZwlFaPSocdhhRBH6M7Jr/PODfAojQ
	 5C0MQEs5GmskSlPQMP+fxbWgHvFBFYGyMMLeiOA7bb0OLcqVKgACrVcf1lpAW9OgCq93B
	 hiKTVluCvAsfjfZuDXC5Pbfh2/LnL/od3CLVUae23MoWAbl/7fnNoFlHH1969MEmK4QpB
	 PZdBQWvKjmG+DRT+WsgCJ4FMwARbuoUunZXNVC6kPtBZ2U1LQB7Yg61UYMnXzMKbDJ8Ee
	 BrGDMaAo5v/WD2xmU6zDzX/SiSu8uLZmwN9GPF4H5aK3IsjexTtUPRSBky5kK/sFMPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4kQSDrJ9Lx6VzMErwbPjh02ZYvyDoe7xI/E73IRbi6U=;
	b=Co+nG3os1G5e06kdGaXp4JfuQhMYLA/opN1QdFxdm4YVANFMeYm94zKYZ4DMTjfUCzw3
	 sdKEDa2WjIuj52k+FpB/QoTBZluJHwQHKVKkmzHGXRFVJNO05gEV4UPkxPoO857ztXnDx
	 4sOtRNUENep4opqayxDQrN038ZQIzcUobDegLssE4CDJeYIbJc9grDC68semtRRQYFI/o
	 X+fzr8KYOrrSyx3khghY7ip2ejJk764AY7U6lLoPrTWUoeyqKMiha4dnx/9rtVp9qqWxA
	 sfDduYZ/j1CDIHapewWupx7uqyTL8K3tG+3ZVK160teRgJy5CtDXfQbTMfWourKsAdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnlzZCKN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38CD606A68B;
	Fri,  1 Jan 2027 22:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnlzZCKN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841168;
	b=rdP+roNHoKW/utEwh/6GUHXqJzS+V7BGXy56GwEDTMLTlYPM1RdQ0KQXTsarb0h/SOSt
	 eDwHo46W6J60MADi438+wSwF4Uwrd8F9hOt5tNOtyJtNEW7/xSMMnzMKa/SaL+LXF+Lpg
	 3N7NckqkyXJ2qex8sLEEKVKm/6C5fobjzxbisQ5TxIHTkDYmggNUyNa0OhbPaKUrDMGpk
	 p9bHhh7/BefHW+uJIuiThjSPwNJkROFsUctG8rW+Ldihtgsb8DxTEzKEkY2a27xJp9V3B
	 K1egTGf5D6PAeKc7gN0XzMMy0YcT+7QKTs6TWEbErdhQ+K6t6hKCN2m84J49WmCvSlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4kQSDrJ9Lx6VzMErwbPjh02ZYvyDoe7xI/E73IRbi6U=;
	b=lwNVERB0760mc+6xal+zFEDDXzl110tpe6+Iwihwvp21jvnfu5umfeXzbNIOu9DV5co5
	 g0yX/Rj3Z4eo7hNLaB5t3+kVWV9G4EVBTu7cUaITBiT5AHFNAKoTHnbZ3KGtvJ/wT2qkf
	 blNldUsUhGUdf8u17si/6BvGwu2evSMDrg9mDi4UFP+Zaj2rhQ6TuiM4scTzPsnT+rnl0
	 LWRBd3zUKBRWu9URSqNZjYw1oJd2JdeYvZX6ePVEbrl8LJ3NMZ61sH+AZ/YRqhwr5jWgl
	 DMq+Ltyg1/8NlOLvsz7RlxQgW4kECg/JXuMSYfIt9fgyA071qiv1zwojevLC0xowUOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C48F61F000D0;
	Fri,  1 Jan 2027 22:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841168;
	bh=4kQSDrJ9Lx6VzMErwbPjh02ZYvyDoe7xI/E73IRbi6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jnlzZCKNuyvLCYTO00C7CarlXNmAU9pvG+iac0FupfHrAvgs82ggZ0TZXB6injwvE
	 jrcoRt2DNjrHD8PtweakKPk5/lRYuf3aba/GRNe+PLTD2hxKt1vwoS0Or6/Tg37hHw
	 uf3d1MxLha/kl4h9ZaHct0AS0J4rRjXLFhv88U8FERKYEWONwzPbKz1L6FDc3T9Uhb
	 JCIk34rlYTxWnJc6umWc5yAmwJjoGsP5ZSXHsWF+Bhm+TzySWOnYlg6iINEVTiW9zy
	 MFRYh/dutz+pBjk6FH1SJuEa65pxNR+MZdgSQOAK9ntpHBo+MgAAokg710FBMaHibO
	 lqP3bt28RciJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50A1559345;
	Fri,  1 Jan 2027 22:06:07 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 01 Jan 2027 22:04:57 +0000
Subject: [PATCH v7 2/2] watchdog: gpio: Support reset-enable GPIOs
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
Message-Id: <20270101-gpio-wdt-enable-gpios-v7-2-9c1e3c7b6673@wizle.tech>
References: <20270101-gpio-wdt-enable-gpios-v7-0-9c1e3c7b6673@wizle.tech>
In-Reply-To: <20270101-gpio-wdt-enable-gpios-v7-0-9c1e3c7b6673@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841164; l=9696;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=+f/lKgqRpP84RAkJMfJgyLlrNxPljSiHr7d0TbwJJIs=;
 b=EWUdZg8xfs/1Gy4QR29B48r2o9BO6DJq0NswHuX1vSCL550qYXk09m17ULOm0IQZ3O52Gdbjs
 xvEAnyow3BGD16LzmMJCwi6UQ5a0VrLowNoHOykWjtaeca3qr6y3Eg9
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

The reboot notifier stops the watchdog without the lock of the core,
while a ping or another stop may be pending. A driver lock serialises
the operations. A ping after the stop neither feeds nor enables the
watchdog, and a second stop does nothing: it must not touch the lines or
set WDOG_HW_RUNNING once the core has released the device.

Check the errors of the GPIO calls, so that the lines are asserted only
for a watchdog that is really fed. If start() cannot assert all of them,
it deasserts the others and disables the watchdog again. Do not set
WDOG_HW_RUNNING in start(), so that a failed start() does not leave it
set.

If the lines cannot be deasserted, the watchdog has to be fed on.
watchdog_stop() clears WDOG_HW_RUNNING before it calls stop(), and
clears WDOG_ACTIVE and updates its worker only if stop() returns 0. If
stop() returned the error, the core would feed the watchdog only until
its timeout expires, and the system would reset. So log the error, set
WDOG_HW_RUNNING and return 0: the worker of the core then keeps feeding
the watchdog, as it does with always-running, and the next ping asserts
all of the lines again. Do not feed it from stop(), as that would ignore
the minimum interval between two feeds, which only the core tracks.

If the registration fails, nothing feeds the watchdog any more, but the
core or user space may have done so before the failure. Deassert the
lines if a ping or start() has asserted them, and disable the watchdog
if it runs, unless it was taken over from the bootloader. The core has
removed the device and its worker by then, so this needs no lock.

On the TP-Link SG2218 switch (RTL8382M), the GPIO controller registers
seconds before gpio_wdt probes, after the switch and its PHYs. A
gpio-hog would arm the TPV706 there long before its first ping.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/watchdog/gpio_wdt.c | 180 ++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 164 insertions(+), 16 deletions(-)

diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
index 4f4f9e9a70312..975e36be5b9fc 100644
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
@@ -47,62 +90,142 @@ static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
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
+
+	ret = gpio_wdt_feed(priv);
+	if (ret) {
+		gpio_wdt_disable(priv);
+		return ret;
+	}
 
-	set_bit(WDOG_HW_RUNNING, &wdd->status);
+	priv->running = true;
 
-	return gpio_wdt_ping(wdd);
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
+	/* The core and the reboot notifier may both stop the watchdog */
+	if (!priv->running)
+		return 0;
+
+	if (priv->always_running) {
+		set_bit(WDOG_HW_RUNNING, &wdd->status);
+		return 0;
+	}
+
+	/*
+	 * The core has cleared WDOG_HW_RUNNING, and after an error it would feed
+	 * the watchdog only until the timeout. Set the bit again and return 0, so
+	 * that the worker of the core keeps feeding it.
+	 */
+	ret = gpio_wdt_set_reset_enable(priv, false);
+	if (ret) {
+		dev_err(wdd->parent, "cannot deassert the reset-enable GPIOs: %d\n", ret);
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
+		return 0;
 	}
 
+	priv->running = false;
+	gpio_wdt_disable(priv);
+
 	return 0;
 }
 
@@ -171,6 +294,14 @@ static int gpio_wdt_probe(struct platform_device *pdev)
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
@@ -188,6 +319,10 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 			return -EINVAL;
 	}
 
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
 	watchdog_set_drvdata(&priv->wdd, priv);
 
 	priv->wdd.info		= &gpio_wdt_ident;
@@ -207,10 +342,23 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 	} else if (priv->always_running) {
-		gpio_wdt_start(&priv->wdd);
+		/* Not enabled before the core feeds it, as registration may be deferred */
+		ret = gpio_wdt_run(priv);
+		if (ret)
+			return ret;
+		set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
+	}
+
+	ret = devm_watchdog_register_device(dev, &priv->wdd);
+	if (ret) {
+		/* Nothing feeds the watchdog any more, so it must not stay armed */
+		if (priv->reset_enabled)
+			gpio_wdt_set_reset_enable(priv, false);
+		if (priv->running && !adopt)
+			gpio_wdt_disable(priv);
 	}
 
-	return devm_watchdog_register_device(dev, &priv->wdd);
+	return ret;
 }
 
 static const struct of_device_id gpio_wdt_dt_ids[] = {

-- 
2.47.3


