Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841168;
	b=x99ng7M3mz0Tedwq0HYTUYCprws7I61dKDauu3klM8MT5scrstI8rMukpR2rUfx6yR9s
	 ZO4bMVt7Z4I+7hszvcblSNJJ3N4rbcrf2fTQKtW/II8p+ozSotMYYOhKpd6Kg1XoVL4xN
	 pXLO/b9+9/1iQw8Rc2B8/db+naXbhkJjYDg4UONAgC+aa4DsNHL6HLCekgYwZ9qqQgD9p
	 lVY2u6GrzhrVVxpnwyKXHgjdS9i3IWqdM2TDltvPeHUJGzj2xe2MNm6oQMuIkYtMrhtb5
	 AFaa2+kjG5wCmpWAlpMDMJyINBHCbYotDOyFUJ+27JWZVuIL7XCRpOuRz6C2onI9M6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9q2avCx1qlN/aL1/g/EGUa+gF1J2tLVjxiMG5WSyPO0=;
	b=03MbBR7avTNvyNV6pj3CL20IL//5g2MBhD2f9B7lFBE7VL15WDRyaq1tigP2KnrxEUQ+
	 nSYMkmo0z2szXjMZisdKNmJpd6Kvm8Q0tV9gaCMeq0boYk2fS4Ip8VAjBicyuzPQWhn9O
	 p7ANpEzFYDRli+qknwH0XCGFtKiR9QetV51ljicj3d0h73MabXCTvFX0sX0wDmJdO4xIW
	 JJ/B2jFZYQVlWJ9ZIOL0BZlOg0QeJgouLcuGWmcH4gb0tUnXeXuL1J3dxVrWJniSDcDQn
	 ZihvizLNfWe/zLdY08CCYiDFQJHET92AAPVHuEnsewrMAgZB8IA2bJLEBJnr81mPP6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmwaRyoZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48629606A687;
	Fri,  1 Jan 2027 22:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmwaRyoZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841167;
	b=F3MewKT1yvd9Dw3tYrJUE6MAbJiS3cqjP5zcAanulYCPV/1JHBLICwpGAyuoxvytpqkj
	 hIOZ2utcGh/A8/OLTurktEoBt3J8MIKc1gDeO0IOyc1cqgeDE0ZLH0UvHlSu4lYCLGkMC
	 n+/Yy8uZ3Ur8MPKq6D9JkXKdNMtum1XgL0xHd4VHFt9LAsg0ugynCXKOZu2Vhu8VooGAc
	 6DrRHUooExHHhaxOUlTb9CUyqmqj/U1bvngX7UfXeKrsBOjviJkvc4521kYTKP9klHf2S
	 5lSHpPycI78CuM/j3hkXos2XVwvoM8Q2qtlDgO5kktZryM3/pZZgsuZPrE0S+XKKPgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9q2avCx1qlN/aL1/g/EGUa+gF1J2tLVjxiMG5WSyPO0=;
	b=STYl1fJQ4Ap0Ii7Y1K6a4wqNrTrv3n3tHihHZUu2gAlTTKSesiz88rkW1TisF96kvIAI
	 q3p9qwoLDoqALjM4nQnw5PIpZWVIUg3FEUEnK/0A3omofE8mDlLdc+M0Z6+3tbaJTMjTq
	 pgheD7dX1eOkUuC6aLrmHYY8k8MG8ptm3mied/t5suerf5sZQlF+NzV/s9UmtRqPKM5aL
	 8uJqDsnDA0rRu0NO7G7U3HLgDC8ydMuGnTGxeQWu4zW5ZY2nUfLwO7AQrL3TiGuzxeyZw
	 oPjKkes/6sJCXHFJHITfVL8TjW06nYa/zN4TlEgRuIuFW9mGoBIQzS7KJVEq+MZLykw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71DA61F000CA;
	Fri,  1 Jan 2027 22:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841167;
	bh=9q2avCx1qlN/aL1/g/EGUa+gF1J2tLVjxiMG5WSyPO0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AmwaRyoZ0o4ofK3Gl4/XtGur9dYGOvv1joWR6IKOouYRR7olKCxCn6g7Pzfxy5zRM
	 FZIhaof3AVB8TbmfqtalnQ50BqOXWvI1GOSCGLebWTvS2dJ7kdYjT9tQBtZB5/5hXt
	 acomUbUKpRuO3NLsVHQq/K2PS6GOcVDsOlGBfRdw0XSyS6En4DempIATgj0dNo+c3v
	 FnoIxEDt4G8xzMfVZyhdoNH1tgAx2DIRDwOlm+MJj97HIeURVK9/xGLe+c6qNpOL1r
	 geMk+LBL/uy2/jXp5J2paiTWEey5rM0UJ1qR4yPveiQCCfgn0oxmSnFdlFQ5zwnxYJ
	 vYYdYnj2NoBaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F255958EEC;
	Fri,  1 Jan 2027 22:06:06 +0000 (UTC)
From: Anatoliy Oleinikov via B4 Relay <devnull+admin.wizle.tech@kernel.org>
Date: Fri, 01 Jan 2027 22:04:56 +0000
Subject: [PATCH v7 1/2] dt-bindings: watchdog: gpio: Describe reset-enable
 GPIOs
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
Message-Id: <20270101-gpio-wdt-enable-gpios-v7-1-9c1e3c7b6673@wizle.tech>
References: <20270101-gpio-wdt-enable-gpios-v7-0-9c1e3c7b6673@wizle.tech>
In-Reply-To: <20270101-gpio-wdt-enable-gpios-v7-0-9c1e3c7b6673@wizle.tech>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Anatoliy Oleinikov <admin@wizle.tech>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841164; l=1664;
 i=admin@wizle.tech; s=20261202; h=from:subject:message-id;
 bh=3OD80hD+h7PfdOVbOLKxtMcCWHLUm/kiU5oPLkMyuiE=;
 b=xqyN4p51lipSzdGMQuJ4jfL/f8P9Pyk0iT66WAf5SxaqXrZiBC78pAbx6btW39C8nQibFrJ03
 HsvjKckX6SRBF9vCrrhohBVUlOCLoZ2PqaTnlo7acFH+JC+BAQtVr+w
X-Developer-Key: i=admin@wizle.tech; a=ed25519;
 pk=hbyYTn3b70/Mc+SQK74Eisxf7NdLpEDQYKQqi8345mA=
X-Endpoint-Received: by B4 Relay for admin@wizle.tech/20261202 with
 auth_id=1720
X-Original-From: Anatoliy Oleinikov <admin@wizle.tech>
Reply-To: admin@wizle.tech
Content-Transfer-Encoding: 7bit

From: Anatoliy Oleinikov <admin@wizle.tech>

Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: it
resets the system only while those lines are asserted. The TPV706 on
the TP-Link SG2218 switch needs two active-low lines.

Describe them as reset-enable-gpios. They have to stay deasserted until
the watchdog is fed, so a gpio-hog cannot drive them.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
---
 Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
index ae85f1b39206f..20e85121e022c 100644
--- a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
+++ b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
@@ -18,6 +18,13 @@ properties:
     description: gpio connection to WDT reset pin
     maxItems: 1
 
+  reset-enable-gpios:
+    description:
+      GPIOs that gate the reset output of the watchdog. It resets the system
+      only while all of them are asserted.
+    minItems: 1
+    maxItems: 2
+
   hw_algo:
     description: The algorithm used by the driver.
     oneOf:
@@ -73,6 +80,8 @@ examples:
     watchdog {
         compatible = "linux,wdt-gpio";
         gpios = <&gpio3 9 GPIO_ACTIVE_LOW>;
+        reset-enable-gpios = <&gpio3 10 GPIO_ACTIVE_LOW>,
+                             <&gpio3 11 GPIO_ACTIVE_LOW>;
         hw_algo = "toggle";
         hw_margin_ms = <100000>;
         hw-min-interval-ms = <1600>;

-- 
2.47.3


