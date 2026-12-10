Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892741;
	b=MFVp/GgQX44CYPuxtIhPr8juu1b10W+29mIm38T+QSlwTQq3mLNoZlINafLociWJnA5s
	 qPDawVAODeh4L5x7FeKQ4rcx/tOeTzhMsr+ic7O8C90siBVRkQnv4gSzxVCSac5T+D01a
	 vXwbLLR/2M6fxM1U+8ielHgbjd7U8ZiWN+MouQMAfC70evAx5C5GwG7adIxPtmGxriy4S
	 PNDffzhIPfqgXTyHitObk4kQWHm1oA7f3CqW8oxqOGTanBL3NdZ4Jijgw9c4TuWkfG1y3
	 hEaq9S6RT/eBBuSkVq6OFI9jNPjBXX44crB6LKmx2875NL5aPyVAMqexJXmmxti62Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892741;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=DhUAXsZ8GIb1fV5v/dlPtpgoSBNVB5vTdcU2/ZDwX5w=;
	b=4XQEc1gRZIJeEExiavNqx2Iq22e3m8FSdpMr4X7LtG6siDdgMN+9YetmP8tHyL+f5r9x
	 PYzBNcFzAbbQQEqn41hcKou9EFp5pSIgn95KCenIVtEa+tFlVKOWLpugT3+0O+RCoO5c5
	 cFNf60iKnNnd6JLMe/axhFnnsKmoiZ3SMRWuujg+yXC25jdh9th4KBAg/DKgrwGKeWFSg
	 G0BbhXn5Bz5C1XUA9KdcgUQfjn0Ulg+FKjvMx3nMuMNWnlLyjtLMIhgtLua0WAUsmu1WK
	 gGVBes9JY8fOjVJqZ34b1iiJbmvZBhzYpAAwgfj7PRCpE5WIUHayqpiFj/k1nDrUtOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IcRBz6H+;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808C2606A31A;
	Thu, 10 Dec 2026 08:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IcRBz6H+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=DhUAXsZ8GIb1fV5v/dlPtpgoSBNVB5vTdcU2/ZDwX5w=; b=IcRBz6H+J6rJ/+yth9S/sdPjKf
	9jneCJSOCjh3k7jZox+NGtqsk4vUXloozNR6+2n1SWmokEjQuTvWMcjvQZLJSiEIxcoLzP0u3ikym
	oQozHH4rC5NN8h+ApevEFHq02O9NY2IKF4bIV7fJ/B+n3CSbco+pj3UYQVqP1QL/9lwXzf26vevy3
	rMqmvq9hQmaCJCXyCCInnzcMt74P3lUIP4QbgA2UHRCyeRmfiq2Jw2VaGuMoxNQn0BUuDadu1oaiC
	daSWv9IrH3SQ2Wp7tmryObcJIJ38guZJQXuBJcX4HNcYy8+9y5FhVqYU/EmRmsIg5ohl2BUV7Ax/Q
	REoQYwnw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZsr-000Pon-2s;
	Thu, 10 Dec 2026 08:52:15 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642 watchdog
Date: Thu, 10 Dec 2026 16:51:54 +0800
Message-ID: <20261210085155.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210085155.7-1-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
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
X-Debian-User: emfox

The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC runs off
the 12 MHz crystal; the timeout is a 32-bit tick count split across two
16-bit registers and the current count cannot be read back.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../bindings/watchdog/mstar,m7642-wdt.yaml    | 38 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml

diff --git a/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
new file mode 100644
index 000000000000..379defd165ac
--- /dev/null
+++ b/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/watchdog/mstar,m7642-wdt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MStar M7642 watchdog
+
+maintainers:
+  - Emfox Zhou <emfox@debian.org>
+
+description: |
+  The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC.  It runs
+  off the 12 MHz crystal, the timeout is programmed as a 32-bit tick count and
+  the current count cannot be read back.
+
+allOf:
+  - $ref: watchdog.yaml#
+
+properties:
+  compatible:
+    const: mstar,m7642-wdt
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
+    watchdog@1f006000 {
+        compatible = "mstar,m7642-wdt";
+        reg = <0x0 0x1f006000 0x0 0x40>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..964739c08ede 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3336,6 +3336,7 @@ F:	drivers/clk/mstar/
 F:	drivers/clocksource/timer-msc313e.c
 F:	drivers/gpio/gpio-msc313.c
 F:	drivers/rtc/rtc-msc313.c
+F:	drivers/watchdog/mstar_wdt.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
