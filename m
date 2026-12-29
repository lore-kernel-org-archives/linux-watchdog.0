Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575821;
	b=NFaMXnZI6Y2VptCc2Jmqi/td0OVnYMp6D3mA4zJ1e+tkZj59Kj9os7E86mw60KCyJ4rI
	 eauLxM7/XOFVrX+QrY/N/FNqJ29InbQqjXjj6cLfbgzze4F16W9+hHRN+dWIzNeuweuLi
	 UJ76xz4C8Rc+tOB3kMrkXlaaLa/cBOb8GQfJlgs73ddLtR/+jsyNmqTu4DSqk7mZYtJGx
	 Epa8wdX1aZvFCEWjvv84omIxnikj3J2mP/w4eydahyUvT6+xL4SxdWGFD7qrGgxrG0vn4
	 l8nzSeqXqGI4cqqcmGjb2MLoV0FsCgXXKhXJEZ8MRj5DcCEmsvMk00PACt2qIJEQInA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
	b=pY10qr59smP3vKZCrkkXNZxyOlFzCp4xXYTbAo5B4pjgNSU/GXtryvluXNls9Po3uPkU
	 mtXAdFfht0baXm9ZY91bsR+ofUrtR/1qFFwjtUXUjH93iZ4HR+5jCg0Sq/YALb2tNXULm
	 6YjEwejlU8r83agYy14gdTD9hRLcqEZIn7fuWXHIjkt2n+r9m6krqDs3H0yaksPyKIYDW
	 PaOb7HCsK71VqF7Tcm4n75u1tecQjPVD0inBhWQKNNVOW+zgtGgMP3ZREqdJmWnum84bb
	 kL5nLoKaXIq9Mi48Tjy2w1MiZmBjDmEFpfMLqOJLdr+Urx+TOBRDG7E5QBN62n39dvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E9A60A2617
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E9A60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVc7WLWK
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560203069c7so75899931cf.1
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575820; x=1799180620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=EVc7WLWKjW5YECWRRmZJ5BRy+bX37cENKZO6PHJmj4Y2a7nDwaAKe5sZtSwBNayH73
         cP6cJE811W0xo771TrjV28yr89MtdBvJoSWYi3+MMqTosL1EKy6RPfH7dwnbF5qeafMW
         n8BTD6KqrDrklbVcv15eawMdk6w1MZvY+q7bhLZWbHQsWAStjRyVoYgGZgQa0WJJNMzg
         2HwyK/Jr8s9BNBq1z6PLinLYjFZWX3LsrzNf994zUNVjvkzKzyni+tOLXkioGe0CRSTm
         UG7q7xo5R05of5QdH0k8OvAn2Y9CQ8Bk/4okvsOGxfiJE1m8+l5ZKmN4eBB4v5fv+Fk5
         Br6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575820; x=1799180620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8sNRjNYNnu2iIeMJtSjWalWuSCkhOLiZeY9nx8117Q=;
        b=JOeRxPPJYR+Aj1lGgjp3IRHuQJKfGRNvQe0pzQd2sPpUB2hi77vwOm35IYyq/RLLOi
         nDQHRwIwLezyiIZVGddAwlb9zLs/0O6jctUvX7A88kca0WhEUrww8LborlkpyA5jnyR/
         HtOxjuoygcDfPcSk2IJ3C6hcK5+HOulBGTqHRLLPl1JcgLKMcCAzjJIbVpZFMTm2Adnk
         /leHKIdBhlAr+oRjJeVx/PLv+ZTxTpuOZi6VegkRunjDG+KIsAbx3L3j4LOF1lFAG1kD
         nZuHBbW154Ji5v6reIoi5URG1beNnC6E6ITKbT+5Znmb0qDLbabpSPZPDNqlJGFcIKdh
         Trjg==
X-Forwarded-Encrypted: i=1; AL+hErE1B8jhcjYUIVBTr44VMGzsjP2JPpcPgjbH4cmYpee30tvo8wzD5/oKtEsQXYlpHr5HT3c1REO1mLJvkCmZuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsZDx5eJEAP+9uSetxj4DCTtd8II5U1u9ZDgZCPBb/UeGKH3HP
	I7EDcoK/IZe7lisqaNLSkRULPJtFni/8JPCqFb/6WLarSenNZECHDRuR
X-Gm-Gg: AZFdTZdquQX0ki1NuAoZEhvh9QsaXFZcPbRjXjGbTg9/D6QWyzKTQrtw7uvhTj5RoT3
	eJXZSnFjJ4NyAaO1Ix4fcXisOl0jcF3CAXrx2bpgM3x+2NGL6K3hzajxoN7nrO6Qm2BY6EIpfUE
	FaNVdgal23vpxYxAcJmnDIc1rrKHAmmttcC5XIjZSs2hcn4FrWmhHTfkRl9xjktMHnApZPBlKe+
	nUjexWZ73pYfdUSHRJ96+svrcuHKoBMEJQe3mfIakhe/RwXcJ+osP2YeQvKLgJiyMNuJigyZ1CA
	whsHrSxeh56kNe0dXIzgTbtKNcuUJgn+PE6cZGis/8e8Dwl5+OLJMk7QYOlLHRfoirTws4TZ/Hc
	evyIDjcxwHAyVmWTW2LFKUcaDIkVeBPS7z3NNshiPV0GBKbYqSDUH0qrLTarV5KBO2FlgubxmGz
	7BwlgMXVdD5pCBNWS46qqMaWwpT//+U951Fn/w1J4t5LcJwoT7ftsCU8W9bzHmm9+Gwra8ZFsVT
	YQVhRG8jGTwd3LHGoJQ3WYiOkXH0+hon/SvsW8pbdiTCre5zb3LXaMZH7eeZRwl40l8E/oVGV1Y
	7HY0pXHuBppEowo0j+ngyRh0AsqBQG9C6rkm7iqLLXigZIgEjCHV6PEjzs2AJvsfA1NnojumHCA
	CVB6aCfjEPkecJLM4uRTfI3p1Pr/NJ58Q0ZXUapdFAbyYBcw2/Z/AUEKKwA0yVnyAQMalPn1444
	vMXJgh5A==
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr434538301cf.4.1798575819875;
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:39 -0800 (PST)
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
Subject: [PATCH 05/12] dt-bindings: arm: google: Add the Pixel 9 family
Date: Tue, 29 Dec 2026 15:19:48 -0500
Message-ID: <20261229201955.731569-6-trijalsaha2012@gmail.com>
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

Document the five Pixel 9 boards that use Google Tensor G4 (GS401). The
bootloader requires an empty ect node, as it does for the gs101 boards.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/arm/google.yaml       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/google.yaml b/Documentation/devicetree/bindings/arm/google.yaml
index b5977e20f393..080790830e5f 100644
--- a/Documentation/devicetree/bindings/arm/google.yaml
+++ b/Documentation/devicetree/bindings/arm/google.yaml
@@ -13,9 +13,8 @@ description: |
   ARM platforms using SoCs designed by Google branded "Tensor" used in Pixel
   devices.
 
-  Currently upstream this is devices using gs101 SoC which is found in Pixel
-  6, Pixel 6 Pro and Pixel 6a and Laguna SoC canonically referred to as lga
-  found in Pixel 10, Pixel 10 Pro and Pixel 10 Pro XL.
+  The supported SoC families are gs101 (Tensor G1), gs401 (Tensor G4) and
+  lga, also known as Laguna (Tensor G5).
 
 properties:
   $nodename:
@@ -30,6 +29,19 @@ properties:
               - google,gs101-raven
           - const: google,gs101
 
+      # Google Tensor G4 AKA gs401 SoC and boards
+      - description:
+          Google Pixel 9, 9 Pro, 9 Pro XL, 9 Pro Fold, 9a (Tokay, Caiman,
+          Komodo, Comet, Tegu).
+        items:
+          - enum:
+              - google,gs401-caiman
+              - google,gs401-comet
+              - google,gs401-komodo
+              - google,gs401-tegu
+              - google,gs401-tokay
+          - const: google,gs401
+
       # Google Tensor G5 AKA lga (laguna) SoC and boards
       - description:
           Google Pixel 10, 10 Pro, 10 Pro XL (Frankel, Blazer,
@@ -53,7 +65,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: google,gs101
+            enum:
+              - google,gs101
+              - google,gs401
     then:
       required:
         - ect
-- 
2.98.0

