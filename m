Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575812;
	b=lVhMwmsZhj8y6L5uA0VHD2X3n2ZCECScj0/GorULlCLtY1WK6zr6L+PfZQDARN9gmGah
	 6RrsQBMVIve9KylB3vFeAGiKasXg9sOX5uLY6t6IcSHh/mheOogU7QM50hHKQJ4nee7u7
	 CKhm7ynfZZ9l+NTmxGC8pzY60QQbo8yQ8TxhqHwHH7ljuMjR553EKuGf0sXrU/XnoWY/M
	 k/82cE6+zSvcMVqfWEW0tbHRM43vdtYn3D/d1NyU1T3zdsMtscVhWfyYQrRDqymh5XV8r
	 adD0IB7XNc3t0ahfRBVlDdTSQqnIABEpZGYSNFNjYRO4UyYL7TEnJei4pqbwXZnPizg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
	b=eVqWoUSFUug96BSPZqOxJArpAhBXyIXm3jCfztwY6BKQlR7erxuu62/sF/jl3Hql33iK
	 Scob6bYBBEgetG1uhCki/SmIA9OZT5eNaY9q/iCaPDd6lMkcTSIffFKks1qEMXkyZU3+r
	 vOMnLQaKV4fPhotDZe6g2PnDSq/PZF1E3oH6Qqd2q5jVU4IffndrsnkmJCccsTOqXtUnP
	 kgWNKe2uRADt0fJPr9MLiCOTB/Tj9O3WOr8FigruEd1QwKHAyDmvakN6pMwq9sgDrJzYC
	 O5MI3roFdyyfDQbC3ezlo9KNsB0lH2JkE4BD0ihNcWmYr2FpGPN9aGItxUwOh+acKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC55606A693
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC55606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1iUlu74
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56075a8ef5cso67332031cf.2
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575811; x=1799180611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=m1iUlu74DqXY+ReA0cXYXqbh4urJUeIhdCA7rkiYjFvBKkQuS9oleXMcBFFl710wrS
         yIEzHP9/Jqb4Up5MxObSX0Cxa1JosNgiSb9otTXDoxu4NtaiRzDh5FathLXCCsqv67B/
         Th8PROhCLqRSasbcI0KVxJW37U1ctsg5+My/DZjfOU+YzO4CHu12xjGuc7v/1UMZm/zN
         0hrAjdiutoxiBinzQo+Skkuhzl+jQ+w2Df6ffawQ3MOIHWmqbwQR/bLtsPb5Dx2aTHpD
         SOLgkzLs8XAGVh5oiWSMLIZkvHw1Byqiaw+KWH/SaGN1qcQ91IHn349vJW0Cl7Ne8D3W
         Stfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575811; x=1799180611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ir5r2uSmJ7ZX3HzHdK51OyXjS+aVGRRTG6/PxwsylPM=;
        b=F2ydNQZRiQRFbyFwNFO5oYQE4v91IyZ9D645WHYpEgE30KlQieGP2eHMhGXgnCWM2k
         AwJ7ybe+HGzH8SyFshL592hHgcY3jiierjx9d2iT3yL5xzGl+QOomR0Jzmmk6viLKrsb
         /3wQn1fctC+bDog3RhTld/AMatBwRYRjrm3uTuu5y8x/E9ngqeTeLJz8uWfuDbbDYvAK
         VqK+C+EpQY1T4SJbcrNl3ar/4Rg/CxjIzD4HhRAPbi/QbnZRgD1z9dgir7vXVTIAbZ+y
         4Qt6suHcwoGocEkTa5351/maYm/9Ekd2jG8iuFNb/DxPqL9VKM19Dj22UqKB5CY7lvVt
         ZpCw==
X-Forwarded-Encrypted: i=1; AL+hErH0N0H0hf3jZEB2ic7YjuZHU7aziz1asFF90gCzYvMc1gAsgNnCQE0D2CNP+mlm2qOboJ5Mi7owFbuZmL/r/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXC8UaKRVEUKfA7y7T3sHe967lTAYLnchwvrPiFEtUZQtXiqAW
	I/cFi9Kj/upjv/2snikHxWTZ9DkTPMkKxq50CN7uCusWvn4b1sYave5k
X-Gm-Gg: AZFdTZdSmdORUnCOIkBu6wAp4qKGcCJBd5HS8iIQJJwcd6aFBfnR+vw2lYp8jaVXQs4
	n85M/BcjT/Q9tVYOBcTx38mDb+steSgPMepTamYPwy9oLfbmayGMPoNU07+QqvJmn3Hb2v+bf7L
	0Sk/4aWTcNnQVMX+KTohnQ49JSNmBOP/PMWoDcJqqpDucfjcnzKw15Djrh6AzSetJYszRi+oylH
	RwwfuurgwL91tkRiUHoznu5ibUFXvqflu7W5Rq5yNQL9B8a27/TcJMix2sTDpiuGKYcSWnTpejK
	pKNf1ZuTWehgJr7WGAv/okN2BFduY0jh+hvOhNCUQb7woJeoH2Tk1sBWfBHkjVYW0S7DD9AFFF0
	ziBrnpErfsp6PAwheZwSXQfXMpiEnc+Rouh7we0XIhgpDymYIg3npQm3eu7b5UQkq8/eX3gJaLJ
	xyYeecHn5SLZWzwwp+ZInhKdUkzmjJ1ycP/fhejHyS/F/biZPCsa7M26dRmIp+x2woEyoJu52n0
	V/ZQVuwAXItAIPBmrlGy2V6Dx00zaHuU4F7Z+xOm0nLzCdSI2JdaVZoHZiTLolKIbv2yHtHge5C
	6t+2EceE24EfFSA2EhTXwDeYvjUa2paxuHXk2jgm+gAWNKv9EDXQlaBnAh/QM1s1qTsBB1WN1O3
	Fh4ooXzHYDdePoPxof9sInnLyMkR99J/h9QLSPOgnCEgyBum+PuvYEv1L3O4n
X-Received: by 2002:a05:622a:1654:b0:55d:3721:872c with SMTP id d75a77b69052e-5608f50605fmr445885341cf.72.1798575810726;
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:30 -0800 (PST)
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
Subject: [PATCH 01/12] dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:44 -0500
Message-ID: <20261229201955.731569-2-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) share the PMU
interface and the register layout, so gs401 uses gs301 as the fallback.
Firmware handles the writes, as on gs101, but some register offsets differ
from gs101.

Allow the same reboot modes as on gs101. The new PMUs do not have the
google,pmu-intr-gen-syscon phandle, which is only required on gs101.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..3e51812d123a 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -14,6 +14,10 @@ properties:
     oneOf:
       - enum:
           - google,gs101-pmu
+          - google,gs301-pmu
+      - items:
+          - const: google,gs401-pmu
+          - const: google,gs301-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -196,6 +200,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pmu
+              - google,gs301-pmu
     then:
       properties:
         reboot-mode:
@@ -204,6 +209,12 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: google,gs101-pmu
+    then:
       required:
         - google,pmu-intr-gen-syscon
     else:
-- 
2.98.0

