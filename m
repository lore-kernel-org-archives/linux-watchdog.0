Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028768;
	b=cpXu5RFJi96Vq7pZGBGktm8J63kstssS2NAEDKQeN61qU3RUdU+FKrL9WISk04cq/d9T
	 KZ+KTdK/gUULPe2Cyju6B+lD8SJ4l2E9BvtL2DryO29HjVEWzWAcDCQ2STRiDej2SMYHp
	 6oubbwOinmqWPVwcwoVvMA2Q2kKBajZzMxvE1DwhlZdeh3/NPgy8lvzjaObMasHCvmUD4
	 ylKQu9Jx6zS5CzTX2bDGHDOymQ1aKtpAV65Wlg40q6EozTavpIB5e4GKwPWRKXwQUaREZ
	 NApoy4vvj/MKkjiw6SnTo2eBKaLb575iNTKXD/0GNKaMi3se3uF3qGIUWDJn4yktLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
	b=NIu8DiLglTDN7tPu9TDZWpcuHci81HHNpq2rvlcJ8AIVaXED7wP3NGK9bfqzs3e1j6oh
	 +zVPbnyv9S09fW+wYwWZT0+Qfdi9UGcEHOIHAW6qMXt0ENmmSbhdW9eFwSjIzMb8Nj9nn
	 EPxX7DUnbk5kcNVCxj2Fu+0fAgkM/aFc9l1zMOynu/cqVb3De4/k7DP+mfVG72CBEABqj
	 mjXcuXU+DFse6kYtISrkUxoEijVPxRsZqOHkupu/uEAqI3W1IPjcevqqoUvo+D0d8YngV
	 TZk++dOqp+/6yi6jxcNWUVDkl/6dZtppeVmvbx1f/jHBxPpwyXWE9IAjGObOaeVEJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIzyXlsy;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1300606A681
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1300606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIzyXlsy
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so832451a91.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028767; x=1797633567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=YIzyXlsyU2Q+OoyLsASV+TmRH4+zkgMLSm9I+RAy/XayO/r49zXKU86Ps9DRmX6PeQ
         m1t2s7m0gmI9Wlgfb4oe0SxVdWhFZFQBS2HQ31bRq7mIx6OQDhqqjyJ23/HHdj048/OM
         bJPC6VSVMucuY1WAlv1ErhhZii4X8XCkqqq+cWPgQlV2lyR4IVoJqF2SCYpQ+L4rHgl+
         advGWc7GhiplB2JfdmpLMn1HSMEmIKOk1F1LRwy7AfS685w1kyuVXHgxFIj1WW1janBP
         lUcpf58d3WCAceNmceQ38X50QUIIoFvDGkwGiOrL1zZEyHFukCGVyVF+8eiYOGIn/hvX
         EKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028767; x=1797633567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=UweY+MfImmGeGFzjqozo+dHnnxOhQHOgq9fShS02ScXevAbAz1cxlPYiv6LfhBGIzo
         x0hXQuUP/gWX5ggxVFJfRZjc45h56XS/a3QKWTb1heN/NTe1uGcy1EMrUHkPjyHDVYS+
         PUprsCwBdYZgSNBaCJoHIioUHGUrSjSgfz1bxdZsRDEZ+CQo0KCRsaWa4alDCmI9mIBZ
         7aRd8pmBs5FcaQtYSEKAo7j4jD0q7NNVRQOwJ+O5RI6ASwJND7EULpUoe4O2jQuDdsyt
         yezFeLiZr9agMV6/gfxgM2QRMbHTAl8hprTFbyENwS2AalY7DAopThAcafQ+WSmCr2KZ
         Hbzw==
X-Gm-Message-State: AB4q+uEtW8K8kPurD6o6B4EKkKRD7XwZbxoae8ljgtivbrkeHpmFzlZO
	Mi+qp2ifDSUVZhGdIPiWX+MlJ7TMoJAAKese9QIqqzd/TIetLB8nRLwJrz/o3w==
X-Gm-Gg: AZFdTZeZ9zewVmu/LU5lzdfXwaN4a7HnnQTFlZ3VJLwTr19XQ8cypsKSHF2cbZfbs8J
	bIH606lkLh1oDsWHTpAoR9p/k01DEUY7Nh9R29WMJpDG4F9XyQc37u2EiQlEjfyS+KNrXxM5tdT
	geBvZR4O6HNDpFDsuIOpyMHz1ZSKMSaOaejv6LUtaIS3DtvgipQ8mAHMPUqEMeow6CA8GeD1itN
	VQUc7dX0Ai0miPeYECEZL+jQLdW9gRPLxlzkToq3YVYt53Ygz7xeE7oRzLSMISKbL0Mwf++tpAa
	xuLkWcIAmTpP1u5RVMNTIldAzcD791OhYC9sw3itL4GlSGzQxUxH30vXp9qQ4kcR7pDpufhpP06
	oms1XQ5R3VjVMxoSU/XobYUHYJhG1PMRu3kgBdg4ZEqkIVimEmDNsBVXSIDM9lqyW7T9owavWxF
	DhFh1efwGeEs7Qf4QfH06dGP2u9xZOj9l8YVc3tcftwnRAGLfstOGN55W3JhNBG7G2EYct+IT5a
	vB4XGmNypS1t9BHX0ga5Reb0TK0bSSStwDi+y5DZNHm29f35BGY38fTjDV+K2fnnBhmaYrp5yh1
	IgZ/Qw5WzAXxjSUxCTnBmIVkFjMsE8s0I5rUzzGeNgu9/oUfBV/q9BjY
X-Received: by 2002:a17:90b:5644:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b8ba862fe4mr3620248a91.56.1797028767303;
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/4] arm64: dts: hisilicon: hi3798cv200: Add watchdog node
Date: Sat, 12 Dec 2026 06:38:46 +0800
Message-ID: <20261211223853.1543818-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add the on-chip watchdog controller node to hi3798cv200.dtsi,
backed by the new HiSilicon STB watchdog platform driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
index e5010c9d4c39..c0fd60665b8e 100644
--- a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
+++ b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
@@ -254,6 +254,14 @@ range: gpio-range {
 			};
 		};
 
+		watchdog0: watchdog@8a2c000 {
+			compatible = "hisilicon,hi3798cv200-wdt";
+			reg = <0x8a2c000 0x1000>;
+			interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&crg HISTB_OSC_CLK>;
+			status = "disabled";
+		};
+
 		uart0: serial@8b00000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x8b00000 0x1000>;
-- 
2.53.0

