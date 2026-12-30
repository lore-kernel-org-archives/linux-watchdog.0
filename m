Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661014;
	b=oRdvtmzIzKZB3OG9FtdS8hS1r4qV+MQptNeQhXcLz1TUSnU7PtaCPtKJycF0TNAGidUr
	 PfRZUNLt5t8DuB02azwIU4eeXXparaHfgtXEIY3XYkE7MuKh20094kTQvqIt4GYlnVjey
	 D7HNkWSEd0KHFZKvn39L1VCaRfdQnxJFZScXruLpBdPv+1G+bo/YTW9aT9LOnEL5W/y59
	 Kbupluor3D/GxmsTdLxrV79wtQWWVfHIP5O0nkHH7es/Y0Z2IY5KjeL7/pgIxOTMITX5c
	 fQKKGyNTDv8EaIKfI/P0qTggqxVbzcbByqTaKkOLLGJV9tEuzu7+3ZdUC1ih75Wav+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=HRYYxQ6v7pc4M6iz30lVabJrVnpsC/viDMa1UqIgQwc=;
	b=SPsgd+wmcDvRKlqZoYInkMzpPxtOtklSsHHXhBA4Y7Rn4TKayuXeRlrBe7BmGZL8e1ZU
	 CYKDBXkUKLLepczrzFRYS7guLPRXuHa48A3h/u8Tn9OFxihluweE0T285nOH41O1CSNIY
	 rIMnQSKLu+VgZGFk7k8MpsWz3naswsZCpMQnZaZ/NwFt4GnWkDWLOGNDq+L4p9pDPPSaF
	 SAPqhP93NIrqi28ElA2N7VnI008zbDqauZ5ahPcsn2L8XvZZ2IypbFmMS4fq9b3+HSCzI
	 H0gCX9AqdZsetLaxLWzFI+iwAUiI9glC1EiN3EmWd8kBLqB2LPnTl2vg4URuVnJG3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SIordkbu;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330C9606A684;
	Wed, 30 Dec 2026 20:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330C9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SIordkbu
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 2E8C2E83343;
	Wed, 30 Dec 2026 21:03:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HRYYxQ6v7pc4M6iz30lVabJrVnpsC/viDMa1UqIgQwc=;
	b=SIordkbuCMbjeijUI4yLZYoqX2LPXz95uXsX2IJKc7SntTZ+aVtmyExmjOWK1c6ajVYC35
	eXpjlCMkuW1kRHvBGWufNdTqS/98zcW5nmy0vLQriyA4SjDWnLeSRTx2dZgCrEnQPu6WQ1
	FjHN6KQ3IEqPC0w6lRrY50n7LjlOwZvz4xmfoaQU2TK9ux6Zd05B27+KjvKLCg3+WS51yd
	kWKaLcNxkTOQ77ODIs+UdjSly+VCmD/zXEcjXk2xs1Pw1Rha9Ae3jYfsw+4qm1SkBE8MMx
	/2iR14nlYW66mHepmQxATsh48kNmqGGyFuPYfrUuxlFlQbmhbbHaCxUWJRxt7g==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id TXvYY7jOgrUc; Wed, 30 Dec 2026 21:03:32 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:03:31 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] dt-bindings: mfd: Add Hasivo switch management MCU
Date: Wed, 30 Dec 2026 21:03:05 +0100
Message-ID: <20261230200308.1903379-3-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230200308.1903379-1-github@szelinsky.de>
References: <20261230200308.1903379-1-github@szelinsky.de>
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

Many Hasivo switches have an STCmicro STC8 microcontroller on the I2C
bus that runs Hasivo firmware. It resets the board unless the host
pings it, and it also reads the board temperatures and drives the fan.

The functions have no resources of their own, so they get no child
nodes. The MFD driver creates them.

The MCU has no part number of its own. So each board gets its own
compatible. The other boards use the S1300WP-8XGT-4S+ compatible as
fallback, which is the board the drivers were tested on. If the firmware
on one board ever turns out to differ, that board can then be handled
on its own without changing its device tree.

On some boards, for example the F1100WP-4SX-4XGT, a single MCU is the
watchdog and also drives the PoE LEDs. That is a different device, so
it is not covered here and can get its own compatible later.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 .../mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml  | 58 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml

diff --git a/Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml b/Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml
new file mode 100644
index 000000000000..2e8fac1bd392
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Hasivo switch management MCU
+
+maintainers:
+  - Carlo Szelinsky <github@szelinsky.de>
+
+description: |
+  Many Hasivo Ethernet switches have a small STCmicro STC8
+  microcontroller on the I2C bus of the main SoC. It runs Hasivo
+  firmware, which has no public documentation. This binding is for the
+  management MCU found on the boards listed below. It is a watchdog: it
+  resets the board unless the host pings it regularly. It also reads the
+  board temperatures and drives the fan.
+
+  Each board has its own compatible, so a board can be handled
+  differently later if its firmware turns out to differ. The other
+  boards use the S1300WP-8XGT-4S+ compatible as fallback.
+
+  On some other boards, for example the F1100WP-4SX-4XGT, the MCU also
+  drives PoE LEDs. That MCU is a different device and is not covered by
+  this binding.
+
+properties:
+  compatible:
+    oneOf:
+      - const: hasivo,s1300wp-8xgt-4s-plus-mcu
+      - items:
+          - enum:
+              - hasivo,f5800w-12s-plus-mcu
+              - hasivo,s1100wp-8gt-2s-plus-mcu
+              - hasivo,s1300wp-8gt-2s-plus-mcu
+          - const: hasivo,s1300wp-8xgt-4s-plus-mcu
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@6f {
+            compatible = "hasivo,s1300wp-8xgt-4s-plus-mcu";
+            reg = <0x6f>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 4b4b451ec959..9ee8da8eb3a7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11943,6 +11943,11 @@ L:	linux-parisc@vger.kernel.org
 S:	Maintained
 F:	sound/parisc/harmony.*
 
+HASIVO SWITCH MANAGEMENT MCU
+M:	Carlo Szelinsky <github@szelinsky.de>
+S:	Maintained
+F:	Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml
+
 HDPVR USB VIDEO ENCODER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
 L:	linux-media@vger.kernel.org
-- 
2.43.0

