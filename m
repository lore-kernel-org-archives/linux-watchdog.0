Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028771;
	b=Xfq5nPCN1rFNFznj3EsUwkIk0oAp4dkjcxxKs5BYeY1FnRW3xqzKiy+5T2txBX1SV65O
	 U1ebVOsiNKqJtlpsHoo7ZYvJP7/Q7Kq5Wz493AhIWV/lP+VP3d75XWwua3mSAIMZ7QFNT
	 4QOyeNpSTGpzVYVMHAG9OFa9SSUihCAgNaL07Oc5ckzT0NSt3fKgMy/QscBR2ejzMCRFf
	 xhNOhe3t4vpirVvpM4CqDCFPJtmqFcXNSTJd1ZO1HsdIGI9joEejyI4wzM+1eZ+axKuVz
	 n0y5GXy65vYMQ5Uh8Mj7ZdDi2clC9SGuJ2WKuIujCx7onE2jvois9MbOBilplWnngBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
	b=byilCEODFNqq3aEHY+6mgYcqpu1VGZNvXShoFvJ/fBoIP9DpdBG+9kRIucwvcWMBHR9A
	 EttR4TspgkX0/3knhF6iWA5FU5f2y9EDc+JXdc84RBmYdqvI+34lPHOosKY64NnOCKINS
	 kQfRxX+UUj0oBCuzE043y95GsJFJbBaeEK+8+2k8bseZPdt+CDKY9+m4ovxXOlrcdS9ro
	 Yad+UPtNr0KKu0hGgbjbF1/uQkCLBz/xrEUZ+9RYMWUuluYd5l+vYXGdV1Jq99T4H4q2a
	 1jRu37Yc6bPfSlsXCZ4x+LXT8Syf2KsO7NkCIy0pVocPk+J3LQHFz89bHmh3+zjd91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRQyKHoB;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5F4606A33F
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5F4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRQyKHoB
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce175672d40so631493a12.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028771; x=1797633571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=BRQyKHoBOLvgBcvOMZRuZF8bPsKHeI0Ixp+3TG/3vZ+iARbDlhKJmnd79RG1ql+WER
         ZeTHlootKUKW7cjCTxs6ciNdQsE1Ms09reXmxjJZIfwezQHAiLII/vUZaD0/b0AXqMiK
         O5MQsCmjYkzTc5h7fq5Hv/Gq1A9RVDQVFIYpLW03vd8gyE8Vn8At8PkveItNPmKS/mIq
         Zx3K43pVUmcWVazTY0ZUL1hYT6k+hblI+xrmF0cowmzqupG20amhykJNrtgpCnmpbkk/
         Qako06Mbmu/qKS9c3+7fW86CCeblkKKAB8gKmz1hbAQNlXUoP5XnZxq37njax8j7BKmt
         hzjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028771; x=1797633571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=wukGGm80KLLlaHJKyr8EtX8uN6ssHpsTxgOSeiI4EvdA/V8UUkXwMZbgphJk3gvuZq
         KQpKyMrg477mX5sqeRh28WT8UXaDxDnSLnYAcBRs1T5V3ilMB25Z82XQ85NEOYQBTiIB
         tt52bGSVMvz9JQOTXAAPEH37CZdtMBm1KEkqfYDSfsBgUmgsn49N4ZcLCtaVG2KYqSLA
         AvnzC73Jb88r6wVvNOq++oJXJCLUMjY+LK5MoUPVhkCN+BEHlZPVrY+s4MF6INEMTvWi
         m+R0iWR7jHTlWaRITaY6or6xUBLBDE0tMWujU/3QxMXlOagngf/6sXb6WH2cUel3imwz
         22Mw==
X-Gm-Message-State: AB4q+uF4BKPugHfUbpoACljjMdpK8USGWaAyEoCC84HzcVjoix/2Cnwp
	VRbF0SUpS5lKF0TkR+hxzFe5UhEvSBe7/o9Z2AThXHpdKkVgggjkujBCmdAwFQ==
X-Gm-Gg: AZFdTZdob7bMGWWaU4ZWofuoioLwQ7ZYsH8TJqsSLXWoCqXJCOS/FJfyNXdkHtqyZPP
	rPYgDpMm8mKNT7jle80RouW4+sJKCFRUsxeDjU3+5W/vxH9u+PUxVBio1elk+aiSDBEmNQfaN5V
	VWQCCZpjuN40FlU5c+8SlT9OH5aNInI8QsPi5zDCGfGK80hWdlg42RSn0+OrqpqFEGC6J1k0EcI
	mDrzos+HcRdeIHzCSwH+OydL80kCUkkYd/miQ73b95EdrQhBthxoUaPF9NoULYUKSWMITrv19KC
	q3l+0ZS714oY9h67q9mpgXInJuS2+3wfk1WJOAVFqR/adaaRWSL63uNycpSIEI6EvjLqShWuCkL
	wXPbZEExdio1RnaRPXJb9uO87Fsw5MDE4n0wfD8KlOXp4iUfd32ViGWLIo9pP7R62GxdYr4445u
	ZEJyrzusaeP9u2tPOaSL4lphAl7YpJjPuwdDIyXs899y1ujBDK8dfO20cVxRcSWsPeyYtaw68JC
	b+ctSMSTtfnKRUO9fusDZodPOQOQ79IfmrTqtGOBVvrxxgEVqhqpJkCBl+HRXpG+/1DgOZDOYfw
	mL+5PXwpbPqh8fNwVaoKwlou7OEcRMHLuAnRC3ik0KEzDvisE1NyJefzK4rzkp6KCKlOn6isYD9
	qyw==
X-Received: by 2002:a17:90b:2fc3:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b8e0759aaemr31866a91.67.1797028770622;
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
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
Subject: [PATCH v3 4/4] MAINTAINERS: Add HiSilicon STB drivers entry
Date: Sat, 12 Dec 2026 06:38:47 +0800
Message-ID: <20261211223853.1543818-5-mmyangfl@gmail.com>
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

Add a MAINTAINERS entry for the HiSilicon STB platform drivers, covering
the histb-wdt watchdog driver and the existing histb-rng hardware RNG
driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..65967c098ad2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12188,6 +12188,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/hisilicon,hi6421-spmi-pmic.yaml
 F:	drivers/mfd/hi6421-spmi-pmic.c
 
+HISILICON STB DRIVERS
+M:	David Yang <mmyangfl@gmail.com>
+S:	Maintained
+W:	https://github.com/histb-mainline
+F:	Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
+F:	drivers/char/hw_random/histb-rng.c
+F:	drivers/watchdog/histb_wdt.c
+
 HISILICON TRUE RANDOM NUMBER GENERATOR V2 SUPPORT
 M:	Weili Qian <qianweili@huawei.com>
 S:	Maintained
-- 
2.53.0

