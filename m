Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406629;
	b=IIRZBfmXqcGjTWciQeBZmEWRmbVaYBsqsDYBwHak+b/kXsgLX8wg+wMLUaA5VWgGxvR5
	 VgTo6nZ6pTKgh1qHH17xfV16lY9QE1jSNMTzXzpnj62vLG6v4rIDICWqNvvYLRaTapIWY
	 ZLeEPVdT2hyzmk8XburY4buK9dR0Tqfmh3JLOf815oXllFRccj4fIWJSBID7Szmnxz7yH
	 8h89fx63SVfTJVe1KniWaDeNLcdAP/5Hs6qAHHMJSzW1wNRpsbCJ3ExF83rMGDEmVVIwW
	 ipNTAw4DF1Avo3VxNQVjgsItqqnbp6nPmKRCzSAa0jbQ3edvYcfDfJ44MDTwc2hIYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406629;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=jHLJ94+wdOJuf4CyuB1QsdVOon0R8YvT4vSV/buQxdk=;
	b=PG+ltXEj+Edr7Em2MWRcMGpWTNWN/EQmqvRzunChQU73Y9Hxkg6fItNQO3ihwGQ6R/2x
	 8piXtVnNoEWJA4ZWns9opsS0SLzcfV6TwBP7Rh7ZU4BMLB9VypuUo81iHQ8l8VHgRqc1L
	 nHRuzwsoHsiRr9f1ugACARQM7XcA8CuSDrXFkRHWEgOXW3zpXvP0JFIuTouFE6HK4zyNl
	 YKDRZ8u9A5ISdV1XNQvwOE0LpVF12x2t/phzI+LmmD1R1U1DlPoPfEg+iEr1Vcq7FahbQ
	 U338KUZKSK588AWFuuWCd3p+VYjFhZjyBdY1+TUIzIbKA5PBqSj+z6llTyxw3SWXDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=OMORHVCc;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14990606A322;
	Fri,  4 Dec 2026 17:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14990606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=OMORHVCc
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 733864C0011D99;
	Fri, 04 Dec 2026 18:48:30 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
Date: Fri,  4 Dec 2026 18:48:10 +0100
Message-ID: <20261204174814.453359-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406512; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=jHLJ94+wdOJuf4CyuB1QsdVOon0R8YvT4vSV/buQxdk=; 
	b=OMORHVCcvA+pe6D2K3fQulohv9swTkUsgGby+GB5sNmxEtPVv3xO4hbCuzKANadN0FdTdrKLM5cv
	1TdS7ZKvO1fY1LPY6wSUbMyc/1k9ju/Ag9T/650LfT/C+MyfqwW8mrP+u4CDXpxuVV99+4vp9gO1mS
	Q1V6cSBqazG9CxBtAiOWdP0ahuG4nS23tUnqFM+Ly3NlZns8EUkPnDwLhhX9LOHXyGu3GFvXcbQDDV
	HhwiBEgoKMIOMWrju3IuoeyEJvULnjnebvBqm5bCaJkdOfanireik4vorlgE13chH77/cCFSw9LvLc
	/VWplB6XFbrOPah0+ZV+ZTawbG18YlxA==

Document the watchdog of the Exynos7885 SoC. It has a bus clock and a
separate source clock (OSCCLK) for the counter, and there is a single
instance, whose reset is masked through the PMU. So, like the
Exynos5515, it needs samsung,syscon-phandle but no samsung,cluster-index.

It is not compatible with samsung,exynos7-wdt: the PMU bits differ (24
instead of 23), and it has the second clock.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.

 Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index 37d9fc9b68f47..15314824c0703 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -24,6 +24,7 @@ properties:
           - samsung,exynos5420-wdt                # for Exynos5420
           - samsung,exynos5515-wdt
           - samsung,exynos7-wdt                   # for Exynos7
+          - samsung,exynos7885-wdt
           - samsung,exynos850-wdt                 # for Exynos850
           - samsung,exynos8855-wdt
           - samsung,exynos990-wdt                 # for Exynos990
@@ -59,7 +60,7 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
       Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos8855, Exynos990 and gs101).
+      Exynos5420, Exynos5515, Exynos7, Exynos7885, Exynos850, Exynos8855, Exynos990 and gs101).
 
 required:
   - compatible
@@ -102,6 +103,7 @@ allOf:
           contains:
             enum:
               - samsung,exynos5515-wdt
+              - samsung,exynos7885-wdt
     then:
       properties:
         clocks:
-- 
2.54.0

