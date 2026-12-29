Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575816;
	b=lqWGYrGEAMrr7aC1/dFgeoU3Cv/0etqa5vMZ9QduHSI5oLBvhXqDB/UVbjrMU6GRxW9R
	 PP7kLcJPMduL+XLJbfqtnmdRJqIGBLkdNWI6TGm0XNi8yqAfkZG/4QabGEAzFJM7s6gEq
	 ofS8lC5EA8whCMa+Y8gfbUvyAFu5YJV4BpkdvII0LNiaA/pA8QXhiu4Dr0mapDrZaqvof
	 u+LyNHWyJYOcqSdmWkX+NrDNL8N8N0OpH6XkB4DXlzW9D1e71/OY30m22QjM32dlP59hy
	 vXsenlV2vCFf1DW0pjITjmWCXAbE3wIS3LXrhwjfmoPQUi3xXCcOegxmpTyjclnk+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
	b=HtPcDRtRCOil5DyOjcNSrZ8eQikAO15yeH2dSFkHsBE7nR//9gS5sJZQtP9iA1b+40g+
	 dTf/SO7xypeYzkpjR+Qf+ll+uXXyaE5p/O7ks1YycjCvLQys0pQzXW8BrRI/5Gi4R9KlW
	 c4C4ikPwE0MgA0fsgHLPQu9knwKNm6kqPOUt2nMGKHa27LTBTuAPVUYUhylRVv5OlIP8x
	 cYeToWeVd+w/kC9wqmSFxG4lU7jlBGaa8b12rQFfhe7bmxIf8I+rr+49DKbpGMnadbQED
	 P9ltSZw8gdtNKqT32xPfYxOVX0RinVdUz5lBxXSyDQ1yXJX2+xhkMct2YJUKhJ0bNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F30606A6BA
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F30606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFYIEiHq
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eba406428so76062311cf.0
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575815; x=1799180615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=VFYIEiHqtQq53znwgU3hL3EzUV5D5u/RnOOI2p7KEEWFJ2fMzbVXjDuvQ3qweBSPdw
         8uUlUvvXWuJvTxag9AAWWAjBDQuf/EoRhMae0YxL6/fkRfzBZr0egLo1g8JCRW4w+RGk
         s3Uo/byJX10IWRC4s+1if8960Mo6PYKl3YZPeNKjmUZm3Gij20PPQ8Z0aZsTEU/Ui7j8
         uSGXaRwWzNRALMuULm55cX20gX6XZqTtpnKIE5/Pkd2XdyOJO/iBLW9/18P3rI7HdguD
         WAPQdFKRZ/5DON00vOZcOz9wED1QjZKthNlw5rqFKB1XjBcj5VAzElqhxFL+ITXXtYPk
         xPhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575815; x=1799180615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3vU5QW5cfVw3aznU7ssoQqOMRRhZaQUAPQ2bOPYnUY=;
        b=OEK+zddhVKHnLbnOPfsVIsXX0qcBCojfCF7GMue9rIYNfw/vh22z0YsN5BI7LTE/xc
         UUV8CDXqvfaKda48/u5NthSpdxlRe9DQsjniXnekbbIkdxEeR7BpJfTV9LjGGMJS1UCE
         kDrg73uUTYqR4JhBlnioODFlvlDXGNQgUTseDkmrPgZlOCeB+Xg4fWPsRwfWinMSrjTj
         J+u3Oh/gG4sqbV0IvD8iGyBvYrl7iPLOBfD8WmqNP0IleFKwrOQM9eP0wWm7gyU0Eaq9
         r1eEhkX0Pj18DW4YF2N+1vGv6AfcFCzHLaO1P869YtOdYSKwM6i5eoD1ePF0XNulOzcY
         Wq2A==
X-Forwarded-Encrypted: i=1; AL+hErEnT9dSdFSiTSKYt4vMjokCtHy2XrMj7zQ0NHidAeLsnat2gGH0bwSpynf85HBYJ5Wc+/AdQB+ws0NEVQ6KUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDMmhdR5clBRc0e9C8w+HDSqYDnXX6Rp9Dd7PC6h17aHtSKUEk
	G5KxFzAzaSaVWiAyAwOiueN8xmzgf6oDan8JoO9jukVJMj7EpEL+Q1h5
X-Gm-Gg: AZFdTZdzPT13uX2723hLYonK64aRGZKooBJE1A+2v07jZelLS8iFIxb76aL5TYwzzes
	a54LGHpQ0Gn+fY7Ihfyocpw1A7970p80ySwvEN2+6UokRvE1JdnSunQtcFk6hmNVZO0C7Ytw8NE
	fDgXA5Vp27/2rgclUwilr/eqoFNN8zDxuF004k2tK/VW3dk+mvAebIOgyJqEx665yQD8yRi7CQY
	J1WVfVjw/6rNozanwYxu/TV4RhmraKlcZLmKZ8fH7dr6JS/BR8XF5YlZhAOzTTrQTzhN1MZGSYd
	fpvYeSE3xbw5dz87iRtUk1gWE14Y7OuC7n5bO2niBurhi0J38mkDodqcMzPrQ/ggKfPhIyByviU
	sWb4xWbo/dVOSdyS2AiMszbqPHjwVvZa27w2uMupZEkJyo3kbIeqbbR0mhY9iQQV+GP1XTBX2hN
	Tmbsee1wlyAG/uNi6hWh+cyjhmC2LIbcAmRSQ0AbUpjAbt6zmAiHT7ClRTF8HZtTWZ8p1PnueKA
	jspuK+YwRkA1UhSgAlgdNHBRfn1w0QqXQldLGsXZxJ1/h6frbgIWF7At4pe1c82BKsmR9oTEp2Z
	uytSHiCCV+3+lXpn0/obzHA0KLDROwY7I2D5wRJutZHyoj/zLOl0AvG9fjqa2fajIxNUrBAU33F
	3r2/8Uoqlq+vkeKieQ9/0K2ZjlEImy8h8deVTiOZpZvGloK92GlqTEvPGApFX
X-Received: by 2002:a05:622b:289:10b0:560:7575:5385 with SMTP id d75a77b69052e-5608f504ae2mr321551941cf.71.1798575815120;
        Tue, 29 Dec 2026 12:23:35 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:34 -0800 (PST)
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
Subject: [PATCH 03/12] dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:46 -0500
Message-ID: <20261229201955.731569-4-trijalsaha2012@gmail.com>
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

Document the system registers of the APM and MISC blocks of Google Tensor
G3 (GS301) and Google Tensor G4 (GS401). MISC needs a bus clock.

The registers of these two blocks are the same on both SoCs, so gs401 uses
gs301 as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/soc/samsung/samsung,exynos-sysreg.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
index 845e0caba15a..deddc38e719a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/samsung,exynos-sysreg.yaml
@@ -21,6 +21,8 @@ properties:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-apm-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos2200-cmgp-sysreg
               - samsung,exynos2200-peric0-sysreg
               - samsung,exynos2200-peric1-sysreg
@@ -50,6 +52,14 @@ properties:
               - tesla,fsd-fsys1-sysreg
               - tesla,fsd-peric-sysreg
           - const: syscon
+      - items:
+          - const: google,gs401-apm-sysreg
+          - const: google,gs301-apm-sysreg
+          - const: syscon
+      - items:
+          - const: google,gs401-misc-sysreg
+          - const: google,gs301-misc-sysreg
+          - const: syscon
       - items:
           - enum:
               - samsung,exynos5433-cam0-sysreg
@@ -104,6 +114,7 @@ allOf:
               - google,gs101-misc-sysreg
               - google,gs101-peric0-sysreg
               - google,gs101-peric1-sysreg
+              - google,gs301-misc-sysreg
               - samsung,exynos850-cmgp-sysreg
               - samsung,exynos850-peri-sysreg
               - samsung,exynos850-sysreg
-- 
2.98.0

