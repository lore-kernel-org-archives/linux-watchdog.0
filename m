Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420683;
	b=WcPspdfUHYLOqdQagPQ4/3U2YzZfTFfL2fInyrFG8As1vxv0+cTPuUFv7i6uiCBbmjqS
	 DFiQj2elhmawsP9x4Qg9FzaHX2jrvDF3XRdUAKV761SGKIqty4vkRZk6wfsfQIshtELHk
	 GrXi7jcRF2gTlYrmm5tn8FyDVX5B41/VaIW8tRnVCpDauSDBPQEmX3C3ioV5llnp63weA
	 t0pZ/Eyjq05RBl1CqfK299+PAMhXgfzHROBCn+sF7HfcUSSmjAa77uO13sKqvfIlSOPGe
	 3N/dxm0qi9Qzv8aApxHQs+e+6Z/9BvOivucyXgxEYHwuAzsyczvXA+sGlzVYTJkD/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420683;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4ojwedSAxLheMozMj59rrLrQQQNlwrWi7PPxPongmo=;
	b=SkHxd2/BCowMosyNbXDt72LazqWI54VPEjWCK7AdDt9BZVliFdfMWpUliJakjP7YZIGX
	 37hitSPb4EKAhCHnzIjXN+eR/vCQSQzLR6iEdZTdmj5eUGbdGYspnORpDrMWvvWDSw8H8
	 EJMW9hCC73fpux5O3prmndbbsOMDVSKXESzKCQg3CLzjAyUinCtWJE2gcQ52NHGkT2fcm
	 D+XIzvbMSt70zWSCYTS9cehoGz5OEc5DZC2GBviy9MjvIEXxjOCabElMwlUXdGADkt2g0
	 QPX1B9/LINjvo4XQ6SI0V+Lcc55xswIrG3TkF84wFyFJEsf3N32/DjilA30bSBaeMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=bVzb71Eh;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C153A606A322
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 11:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C153A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=bVzb71Eh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=L4ojwedSAxLheMozMj59rrLrQQQNlwrWi7PPxPongmo=; b=bVzb71
	EhRZXYp8nUPrEhWwUC+gIU312MOvVOK0uS3BxJVbaRi+zoeq0PB2C6NCrhOWgGFA
	gpYNXR/wFNXqZ1jKCbOD0LT+qTIK2w7OlyJ8r2Z6JQ1D/BbGIIxmeybYPWtmDYvE
	p3qiyvOplUqBtNpjdeDCOSJ2CiSa8VqEkCGHZSCtIgftJ/kjhzr7VOLz3/FoiHPU
	uGvImpmaquDxOh6pT27L3wkbMiLHM5pn5Y/533TFKzfTxMh+3jDZPmKmoaxcD0vb
	93xEXt4JQddV/HkDvUzx7fv08B5S6yZ7DjcdStxf299hU97QtSblpiylz5WMVDUG
	ojKHgQZWekmm7otQ==
Received: (qmail 1024983 invoked from network); 16 Dec 2026 12:31:18 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 12:31:18 +0100
X-UD-Smtp-Session: l3s3148p1@z2QMnb5izpsujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
Date: Wed, 16 Dec 2026 12:31:11 +0100
Message-ID: <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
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

And with it, the family compatible for the Gen5 family. This instance
utilizes 2 resets, but only 1 interrupt and clock.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
index ffafe9a6d3f5..8f0faec932e2 100644
--- a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.yaml
@@ -26,25 +26,34 @@ properties:
               - renesas,r8a779h0-wwdt  # R-Car V4M
           - const: renesas,rcar-gen4-wwdt
 
+      - items:
+          - enum:
+              - renesas,r8a78000-wwdt  # R-Car X5H
+          - const: renesas,rcar-gen5-wwdt
+
   reg:
     maxItems: 1
 
   interrupts:
+    minItems: 1
     items:
       - description: Pretimeout, 75% of overflow reached
       - description: Error occurred
 
   interrupt-names:
+    minItems: 1
     items:
       - const: pretimeout
       - const: error
 
   clocks:
+    minItems: 1
     items:
       - description: Counting clock
       - description: Bus clock
 
   clock-names:
+    minItems: 1
     items:
       - const: cnt
       - const: bus
@@ -83,6 +92,7 @@ allOf:
             enum:
               - renesas,r8a779a0-wwdt
               - renesas,r8a779f0-wwdt
+              - renesas,rcar-gen5-wwdt
     then:
       properties:
         resets:
@@ -90,6 +100,23 @@ allOf:
         reset-names:
           minItems: 2
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - renesas,rcar-gen5-wwdt
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

