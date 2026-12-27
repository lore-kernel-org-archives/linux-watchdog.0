Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798369464;
	b=aEb2IQR8eGpEUUILcgMEHYBUQOFfYsyJ2rjhnEEWxJXvAUdDaBbIbQ1rc35H6BaN4MgX
	 Pwp3G465WBwLFaf7zF+hO+KoDxk0y/B8nxXfZ2++8IxuECMjQzZyOc2tro6yvu6UaGGz5
	 mOZn/cKypSZyQmj7oCSxdmcS/8bfMUNWInO0+NwH2MFj71dYimr+gsTpqgLUsUFnfhcJM
	 hOw+vkqN2ct2SMKlbxGGXf1mBReQf0qLoZOSlYmq7Z8R0euh/d8rdVgpA7/VyVwLNFj1S
	 lXw2jMV780SEkSmFwIQ1qOQ/lBeQX8Zrb27gdZ3D/GeToxyeK2XCrO+TZEaq78+qUsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369464;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Id1TQ914d3M4kLjSaJ/UGyhb7+x2OYG8AjdGQm6GWog=;
	b=X4yMd224xdAxyq3qMmHvNJRC/Dm/tX5BFf+YA68Ku7yhggK/ehn7aEgIXxlbp8YO6x2W
	 HQQuCL49juPAVwRXN6BN8H+w0ZgDUOAp/uDGHrePANJ3BgQd8/B0gfCvD6lXmtuDPMf9w
	 EpA9E0m9ry5xCy/LnJPd6mWXc5YHbhO8xr187ORTdjxWeWPO5slMmSA7CIJJ2yIQDlE2o
	 jk38wBqdl/q7y9Dn9yM7CMVPKAqK18mI/WI1pNTxdM8WqBV8MC+ytBj0ySIigQev2PMEU
	 eje1976uJEp+mtB2pxm9+rQGl2Z6ZJTMfGhIS4G0Lw5BbCrcbzM3n5Gv82+eJ2B8Lqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfrsZmf6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FAE606A327;
	Sun, 27 Dec 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfrsZmf6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798369464;
	b=e5//zNjbIoJc56qzYp/c0GIwHOVHkUQs5VXzz+Chcf7Hl4zCrekh3jZDYVp+DJOM21AJ
	 JOett/DrSIx8TdDBE4w+jq20NncexQdsSvcylcjox+5VRCz19vGaQZmCsZrAfiWQAQNBN
	 Zo3bVqQLB9A7tzQ02ixgIo4JUsg6UEn2RhwxbysG07TY6dEYbJ23m8teI/pzAT5mfyISa
	 BBWagZ5/eyIkgh1Jf0BcT5Q4H5Bg3G22ExElEPwClOXmYNMlDH3GKxnzBv6KxmWQf/ez+
	 4NEPzV6w18/LRaMaJApzbdU9vGFYTIMvLuRT3LbkADk77hZt1+qdjXfYKOscUWxfsKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798369464;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Id1TQ914d3M4kLjSaJ/UGyhb7+x2OYG8AjdGQm6GWog=;
	b=h4zz973T2WNpGprdLkP5Sur9J7ZGXLgHZ2/X+2GHBxFk8AmZLT5y3fnGDlSu8lGbAS/l
	 qjW4Cb8HUxPnhPc+Rv9Cj41AuAct4Amyk8WGJA51ydeCqbCjPjCZVwo9Cnb252JCHs0lY
	 ZmyPHg2gXfMe1wthfmWYlsChCmG832e2nj8pgcCDcrgTT44b/bgfycvdPRlKkHAsasRyN
	 zWYL/EYuRoh6f0RYkUSJz4v3Pe4s8ItIslHLP875wtJdb4/Vpdk+byBMS+iH126YSSiIU
	 6txhgmxDgF7zn8fQzGwt1mXNz4HGv+1LeXDgZR29Q6Q7EejRLXLFXuUxkHjRlJi54FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B49DD1F000DC;
	Sun, 27 Dec 2026 11:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798369464;
	bh=Id1TQ914d3M4kLjSaJ/UGyhb7+x2OYG8AjdGQm6GWog=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JfrsZmf6CbBVyPvyBGP9ltFJEhD4sPKAhLBVKv+o4zufUorVibyXq2Ytx0hQwK1Xc
	 TzCsteUC5oJN+8awbastqopkoEzdKsTCFp5lOZFLtJlZIWwWiRkjjjNQrZ8nP9vpsq
	 8wWUP4PcxpXH02boqMvDFjo3hSpp4DUwvtDhbkiMyIG1TZYU9xtF+Mhguw8kqRwA60
	 SW6UDtR8om0rh9WGFNcuLZxX2pRR7EB2mYEwkN6mhTZnNG4JZwsfw+Mqd+7Lq+3dL+
	 4r9fVLXYkuVbyi9VMxQwZeN051msDR/3MoqrI6tJHMUO+7k2tveWosBUKFmzfh82EI
	 Tea95O94WZewA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 360BF5805E;
	Sun, 27 Dec 2026 11:04:23 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Sun, 27 Dec 2026 11:03:17 +0000
Subject: [PATCH v5 2/2] watchdog: gpio: Support reset-enable GPIOs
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
Message-Id: <20261227-gpio-wdt-enable-gpios-v5-2-d9a0f9182e78@wizle.tech>
References: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
In-Reply-To: <20261227-gpio-wdt-enable-gpios-v5-0-d9a0f9182e78@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798369461; l=8229;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=6Cl58gx1MaOuVcmTPNZ8V8g8QnIzYkhzF0PCkcA9CqE=;
 b=L8qiPM/LRMQ/02P+jFE2FWO4RWwJchE3vo0OlF+0nxgMt7tPCT5ogYg6n6gNpjP8fZ64K3hNK
 oHKqs4JUgGfAcQvUufIETxBbDJLlBfqLoVwMC+a4KLVtznOKkiSaWTY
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
it deasserts the others and disables the watchdog again. Set
WDOG_HW_RUNNING only in probe(), so that a failed start() does not leave
it set. If the lines cannot be deasserted, stop() fails, the core keeps
feeding the watchdog, and the next ping asserts all of them again.

If the registration fails, disable a watchdog started in probe(), as
nothing would feed it.

On the TP-Link SG2218 switch (RTL8382M), the GPIO controller registers
seconds before gpio_wdt probes, after the switch and its PHYs. A
gpio-hog would arm the TPV706 there long before its first ping.

Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 drivers/watchdog/gpio_wdt.c | 164 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 148 insertions(+), 16 deletions(-)

diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
index 4f4f9e9a7..c249a7c77 100644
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
@@ -47,62 +90,131 @@ static void gpio_wdt_disable(struct gpio_wdt_priv *priv)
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
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
+		return 0;
 	}
 
+	/* A watchdog that cannot be disabled has to be fed on */
+	ret = gpio_wdt_set_reset_enable(priv, false);
+	if (ret)
+		return ret;
+
+	priv->running = false;
+	gpio_wdt_disable(priv);
+
 	return 0;
 }
 
@@ -171,6 +283,14 @@ static int gpio_wdt_probe(struct platform_device *pdev)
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
@@ -188,6 +308,10 @@ static int gpio_wdt_probe(struct platform_device *pdev)
 			return -EINVAL;
 	}
 
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
 	watchdog_set_drvdata(&priv->wdd, priv);
 
 	priv->wdd.info		= &gpio_wdt_ident;
@@ -207,10 +331,18 @@ static int gpio_wdt_probe(struct platform_device *pdev)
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


