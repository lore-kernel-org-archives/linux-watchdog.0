Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575819;
	b=A9dl8bE0xe856oY7pV8WAGVYMLyNgxfEBPzekxeJHDDetKUhwAPr4wSGt+1S4v3YGfGP
	 MJd3dMIieOOs4ITi8of/+D5q70d3WK4tpRARBQTpQlcN0bD44zsbzqAVuXIz2DGn52NHe
	 wtwXhoEv1iBqkAVQknchxFxQ5yEpSKDaepS/HnyxoUtvGe+9jxry6RrSKjsJLH1qPGkeb
	 j5ZBQdBiS4kcog83nMYhyIp6arx/eiAeKL/BMlibtnpsuloZoDwUSfw6pudprEeOn//m1
	 6St8lekNOarPkm0cQCxPalzBZ+JGFqXou3ITsgiZbqE13UJHaTWUPATpH854AG5qoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
	b=VVBvjg/ZhHCoyUuIbasYm5b5sKpNW1BDnLJ9oiJl76j2saFqVFD7ToMNgKDNM3VFYZjQ
	 hJnlCWfrXj2VwLYUNSregUqvVyTAv4cyieq2sgFTD71C8aHUt23ce+Wu3JuVdEDRVOfh8
	 PZXwXKz7eaghQ46ho9+pm9mL5W0IfnuW9taFxmEwYv8MmVnQyXKwgCCnNvOKfYM+hSwBa
	 3soufQKZ8MxhikBrpfwn0xuvEJF40Duf9ucdHPUN9+4ehPjrJ9Qic7I07dXgNmBZjDw/m
	 VlxlaOXZ6HT9g0pKsESTEWXOxYhPaL/IHwCiE9ZAtbuFDGDprjvPOL/y1BDsYUTDAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E41660A2607
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E41660A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-560203069c7so75899481cf.1
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575817; x=1799180617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=tYFIYQJlGRsAmhFaTBUzeX00FbrDdmtbvMXqVeVi1psj9dm0GUplHNSp03+o6N2qAH
         fbOWhHQ1TJ18+S2F00Y7Juau7w7PHxrnjFot8yTjdvvs00/VVcLcCWnboN1AwEgv6AnH
         2jXuLKVK6tuhIxpdKd5masfn4zyidCH9ajm1M5rOK55fUUiXAb02rKSAXFhp5ACclYv9
         eemKtUKSfx8eDN8XHGe0fvIkPS56888FWHtBEdDuyluLXleg9OcK6mc4o2VfydBuXkdZ
         lAYCB4u5KmNGL6zISXPfbX3x7OjjWCat3xe/nVq6KAK8eiciNhqz399W8KhgGuQuAuik
         t/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575817; x=1799180617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=dEOcSPaqB+1OuOMn6rlTzPieAiLV3Mtt8m9Abv69TgqCKTIngMsoFfhWeURvDKJWEY
         tDiLLlI90RHzyYqIagtEGxbgLuEV+RchgHFvioI6R2PgpAojg3aG5PxWIsY+6fLofjBm
         g7LqYFPG1Lvr+XXwlowDrHNRu1/ACl76wEz7qgV7Wz1J0wchZzBS73+qy+AQID9iZp3e
         7UYx5p26KlQPrhahHNl+pZ8UE5YGHabKHRLOB1yfweKUflxs2M9UM94BhnJ1mxXT+fqI
         anxtQ/6pJiIrkaQE7G+vNAZUfOdBGYWtg1GFrRwNyqpzS3zGBVc2XEye3QksuRf5ajkz
         hUFA==
X-Forwarded-Encrypted: i=1; AL+hErEuZwUmArhdZtAN7KPF57oZ3Th6t6qP6WnEIAFK8qqlRDxv+AGwRWZgejUbihjD2oUPavEcPOayJtd6qCkkcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2cBKIHN9Jm0ylQ1M0VzalYqaIiqDUN5nWsQEq502XMheYb30N
	cj+fEqE5d5Iw4otjwL3VrC0OrSQ/BjCdcZrJKSOkewVVLi5ff68p2xfC
X-Gm-Gg: AZFdTZfDpxnQMpBezGabUehxGgzq8ZQK075Y+OJ4kGc10LjKJeiS2rUCFWFaqfToXDv
	sQgCy+YVGE6ekV03qeUci8NHLDdalqm4q1z8WITgpm/yS/Wf0ixnaV+TYIH34QgJ2Aj96IqRoEa
	WJ5DEwZcmaJTpWxxEmCfzr5Y2uLicfi8+jCguqoEAKZkMr0lRq3JymyF9V/OR+ya9NLVMdYSTmr
	kDj7394WkgrIE2D4T3GA7+G+ikQfXV++Ob8tDXCMwmUh6iVXloitTc9ihtlYl81Lz1aVdZKo8ZT
	FGYZjZlNoPikvSr+LGuJbzD9eWKjLHQKcz/Go7CbAto2XdJwnYqzd+p1Vu+vZYh96j8/NoX59vb
	TDusak0mnOFSXRgvG1YIPvKOil4ffgJD3OpuuJXEhHYOcBvR7Nbf8yO2W0+j9VZXz5DBPfJoNV0
	0BfI9k1K5sXBtn0cA1vhv7eVhG+mali99WpGSBIOjBAG/b8GzBPiCGRY04H1A2MQifDUCquhETE
	M67KLwoMvdsx08lbIJx7ml8jds/q/arizL7Lj3DhMJBhK3zoV+WWpeeC+7TIHBM0Bn634msnK+B
	NytEQUZlLgeLANEC5FcD34Foq71e64NChBo9NSKr8EoIzTtOP06zF8kYxLDj4To9AZMnMTVZZT3
	8DXXbGz/jcFoUeUx/s+7pdA5uhqhLUtHy8eNcVO9HbDZov1YMbt7vdLkANyHRYhGKtc/Lq8DgE6
	BSLmFv/Q==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr402401551cf.71.1798575817494;
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/12] dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:47 -0500
Message-ID: <20261229201955.731569-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) have two watchdogs,
with the indices 0 and 1, and the same PMU register layout. Unlike on
gs101, CLUSTER1_NONCPU_OUT is at 0x1520 and CLUSTER1_NONCPU_INT_EN is at
0x1544, and bit 4 of the OUT register of each cluster enables the counter.

Describe what the cluster index and the PMU phandle are for, instead of
listing the SoCs that use them.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/watchdog/samsung-wdt.yaml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index a32c47831577..cb37d489e72a 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - google,gs101-wdt                      # for Google gs101
+          - google,gs301-wdt
           - samsung,s3c6410-wdt                   # for S3C6410, S5PV210 and Exynos4
           - samsung,exynos5250-wdt                # for Exynos5250
           - samsung,exynos5420-wdt                # for Exynos5420
@@ -28,6 +29,9 @@ properties:
           - samsung,exynos990-wdt                 # for Exynos990
           - samsung,exynosautov9-wdt              # for Exynosautov9
           - samsung,exynosautov920-wdt            # for Exynosautov920
+      - items:
+          - const: google,gs401-wdt
+          - const: google,gs301-wdt
       - items:
           - enum:
               - tesla,fsd-wdt
@@ -51,14 +55,13 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos990 or Google gs101).
+      Index of the watchdog, which selects its registers in the PMU.
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos990 and gs101).
+      Phandle to the PMU system controller node, which controls the reset of
+      the watchdog and, on some SoCs, its counter.
 
 required:
   - compatible
@@ -75,6 +78,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - google,gs301-wdt
               - samsung,exynos850-wdt
               - samsung,exynosautov9-wdt
               - samsung,exynosautov920-wdt
-- 
2.98.0

