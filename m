Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282856;
	b=JdDdsnuqEQ74rh8GuXrfO/OX+dA6OKBDO6PxyUoeN0nyGOc1yHJL/nSMXdf6iitTt3Lq
	 YxHoMftogG0rBvHfcMMYhnTZz9x/kzEKeDdi7sInCLEPT/8uxfRHL3lytI1mve23NkpmW
	 LvLxsO2LhsYV3L2yxf+uAIeA+WpzIRqnYB40hFoH10G44gmJXZwf/p1XiR7FJ/yn+1Ruf
	 PP5OoiQ0rY7oSKqBse1eVbGguHEfKEc9f5SlLvUbQXu970z6yicS7AnsOCP9RZQZg8AKF
	 rmG6NtlozLv2EpdsPWmdgxP6fgWRK6qgL/a1bS36b6+PahqNLDIF8j53Jeq208Ei3bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282856;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=lbh+7PtN/lq05UZn9XlSlwWSvgJPeCkUVXeCZoxcqXc=;
	b=gWus9Kmhea2kylvVUIofwB0v+6S8eV4y3wsUDy0y0hPptJ8Ba368Q+pGEdLBnGa7+mBE
	 tqWrAYZ2M09r4PkGD8vnq79ZQFZfd7QILjYEJX9nM2lxXrqQt7r4QVW69Spry5OBrKmBi
	 nFvCoF3rWkR+8u9LuoT3P22Vt9jl5Z3rhrQkzAmaQfjyUNl9wfGWYGSZJOH4uJdR9703R
	 7m987TBswXHIbX4Sk04p/qdTK5fL1Zr9wEV0TKnjmDeQ4rkB+3AsENOa099HVklIrbtmX
	 B9/UW35lamHhzdHXsrglN3Jo7NxMaqwCYEwsX6q9p7GgWIYAJ/3xkxfC+S3Hf/V81pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=gleNCOCh;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558F2606A31D;
	Mon, 14 Dec 2026 21:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=gleNCOCh
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 8A7D44C5E4F564;
	Mon, 14 Dec 2026 22:12:54 +0100 (CET)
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
Subject: [PATCH v2 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
Date: Mon, 14 Dec 2026 22:11:57 +0100
Message-ID: <20261214211201.1020786-4-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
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
	t=1797282775; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=lbh+7PtN/lq05UZn9XlSlwWSvgJPeCkUVXeCZoxcqXc=; 
	b=gleNCOChw/m7UIQEv86Fj50gCUh0HjNIc5SilLAbI3IlEfDORiCklsmhu9xOfZyijMCtvPs/ZFc8
	WZ30X2nlcPY+ZaoJnL3gFKsoGM4gEKE9EZf0wdl6AyIJYVsfZlKV094+T9C8um7twa67a5ifQ4FYgK
	gChDceeRZe6lWGabSKhyEVKls470j7pKsxzKLQiPFXgZEzp+GICl7iSdT1t2swJsfp2KbTRevZ3Z1u
	Q6KZWMUQPVyIvljMSdSy4iqm2zQuz0Duhox5rswov5F41Fu2ZfRSJHN4a+ArgUHnlz64i0jz63qDHX
	pEw45Rw8bJfsAmQRB0SdxFaWn2DlFQTA==

Document the two watchdogs of the Exynos7885 SoC, WDT_CLUSTER0 at
0x10050000 and WDT_CLUSTER1 at 0x10060000. Each has a bus clock and a
separate source clock (OSCCLK) for the counter, and its reset is masked
through the PMU, with one bit per instance. So, like the Exynos850, it
needs samsung,syscon-phandle and samsung,cluster-index.

It is not compatible with samsung,exynos7-wdt, which has a single
watchdog, PMU bit 23 only and one clock.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Changes in v2:
    - Require samsung,cluster-index (0 or 1) instead of forbidding it: the
      SoC has a second watchdog (Sashiko).
    
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the probe of the cluster 0 watchdog, the change, the commit message, the schema checks and the test runs on the SM-T510.

 .../devicetree/bindings/watchdog/samsung-wdt.yaml         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index 37d9fc9b68f47..bbffaa2bf011d 100644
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
@@ -52,14 +53,14 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos8855, Exynos990 or Google gs101).
+      Index of CPU cluster on which watchdog is running (in case of Exynos7885,
+      Exynos850, Exynos8855, Exynos990 or Google gs101).
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
       Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos8855, Exynos990 and gs101).
+      Exynos5420, Exynos5515, Exynos7, Exynos7885, Exynos850, Exynos8855, Exynos990 and gs101).
 
 required:
   - compatible
@@ -76,6 +77,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - samsung,exynos7885-wdt
               - samsung,exynos850-wdt
               - samsung,exynos8855-wdt
               - samsung,exynosautov9-wdt
-- 
2.54.0

