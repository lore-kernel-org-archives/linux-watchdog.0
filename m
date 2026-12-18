Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570144;
	b=wZDw+FM4rnRdNA9bg5uv88FT1i2gjSABPnZDB+qmG4z7Q/J9MkRXxY0rNstaG2Z0hTxC
	 MRLPzEAD6VXwKrpHuaVonGxMMiB3LjUFAJmgr7/ujo9VXJxstXthcPWsDOX5XIcghU5yh
	 AqgVB/vnoWV5gTgwFeZQbWN2lj/0j8tgobDoEZGbMDXeqemX7s5o7wGL5g4xf+KLno+D7
	 xtq6GN8YMIvu+gcpszIDI7jbDT1eFEc1OQfHZeoOr/ZIdkRO+Pp39u6cK/OgTmiPRCvOz
	 euoNeM9RGVt3V9qS2yirDzTtLBmSoeGFAuGQ+clCEZh3A8ipYreOBH8KFBNLIQsBJKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TI2pivau6pNrDPKEmOGXyuPYzFq4/kvd3ZCsORYTFTo=;
	b=5iO4L72GVYR+1YuTB2dmwmbkRx4Fin9tPFqY6heRKYweuAxul6KdcbW4U3x0UoadJT00
	 FodH4s45S5OoczDUZ0mM5+l7UxOx8wfxv2987hKDWw938W1O+Ry7JP/KmtAae/FGVYnxM
	 NNjtJQ/iJwE8AKZO+Eo16XlvEtpuQ6z6s/KW/5BdKCNdiVH93kRy3lDXIIBnRY6IeHJwI
	 LDEzi3k/wCISqV1OM3i7HAR/NH2F1ydf7qpF8FmDc80nUSzuvy5OxQm08WFKdvuRt0ZwM
	 6+ZrPnP/XJHVLfHaQAKEXpOzze+GubQ6tTNxK9g/IEKVvxdRjX7ns9pOrr4/7rUWHGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCHUdXZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BE8606A69C;
	Fri, 18 Dec 2026 05:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCHUdXZ7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570144;
	b=vGE+Fz6FAf4Y5WF35c6MBYjuVxOtfPSbKGRqMduI0lt8g472Z3SC84VRpzij+9ny4XSM
	 4Y8PFp0Dawdye7qCMnEdSx1s2WxWeDHYRx7/RhE0wk/m1J9RmA4EZKm4WwIGyW0voMWsm
	 vWadn+XvtNV1WPk/01/Mi58O2p4d1mossvykHr8GIFidXJd2zZMSSXfZbJOoQJIr+Jcf0
	 eFdQAS0jMFwT3bGtA97JIBeIQdOiy0p1MVbNgbgDVG+rm6wZU5zi+byx3sWR9oa0MjWs7
	 cMPe9vCGGFgZKx+lVfK+W36JHsdqukoiw96EEBlIfhANzMm4LkRMhYUE55UTGe9nEDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570144;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TI2pivau6pNrDPKEmOGXyuPYzFq4/kvd3ZCsORYTFTo=;
	b=bAjqY75KNoNVxIPZuZ3LeTPILCSnmbeVa4TlqhXagLfumLXi9LqsxiUTUXu8HkwGTUGs
	 F5RwEGHI+ysIu4R3KuAZIysg3ZNefGG18bjvvPUUJJ/iTj3Gu1Kxh41a+9hCiukgJ0lvs
	 mvfuJIzAyuCXPRJvmQhq8YnNu4K7yIXZfZ5c8avBIGxoayFmuY76BnBSj5e/W2cYvqdR4
	 ZBaNeRYMIitDbLyqqexZcJCtB7wf9jYYzKHSwUmLms5JFDItNji5rMRmHlhAXsdnCA+8n
	 Oc/LY92/w+Pc+IdnsKNjPiAOgxBQ8iGfEIfoCPWKuDlAhJ5vm8bmzM5glMLDBT1zvGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87C071F000DA;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570144;
	bh=TI2pivau6pNrDPKEmOGXyuPYzFq4/kvd3ZCsORYTFTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FCHUdXZ7eZkbOfOHJos3jj2sSlQQd/cEWWgpSpvN3HYQkfKKb3/i4TksRS7fiF/Wg
	 wQioUlfau6MxoAMd/yd+cbtJZ8CdvWXkLF80l5smijyBPchuLav+DiMngrbSdSMqod
	 68fAaCIdRoNP4HHOuikKQgSruWzgOXS2C8qWRi4lxuPAijhYXq0+Qya5HpasQNDggN
	 ZtZg8Zdv1bV0JAm4VcWMFqgp2MMtcdSK6YcFadF7k2KLc6mbBTgsYlma6fQe3TYcRO
	 8MAgRSh4kYcwkGb3X8f5HcGFRV2uSnPVMnrZYl4O3DLfsmiDjd5H4aIKRVZ7kf3Qrv
	 OSzXVj5HACyKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CF64495F3;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:12 -0500
Subject: [PATCH 6/6] arm64: dts: mediatek: add Motorola Moto Pad 2026
 (sycamore)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-watchdog@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=2039;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=f26xWelbtUutd260Y8RYRcyoZGZzgb4lUBUjHaGNzFo=;
 b=TC0WQPHzeWIBXrjglBVe14Pm5FESJwvVqWn7Zq4snT3PzvLvzo74830Ll1BcDl6EyzbraU/hv
 Iv0SjRCdx6XAA28zpnyjbGRaor+fXCNYa9dJP+Qp8zt0VJErdwfqANW
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Add the initial board devicetree for the Motorola Moto Pad 2026
(XT2575), an MT6835 tablet with 8 GiB of RAM manufactured by Lenovo
under the codename "sycamore".

Describes the board and its memory node. The bootloader updates the
memory node at boot with the detected DRAM layout.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 arch/arm64/boot/dts/mediatek/Makefile              |  1 +
 .../boot/dts/mediatek/mt6835-lenovo-sycamore.dts   | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..fd33d1de83c7 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6835-lenovo-sycamore.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
new file mode 100644
index 000000000000..1856789602ef
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Motorola Moto Pad (2026) (XT2575, Lenovo codename "sycamore").
+ *
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "mt6835.dtsi"
+
+/ {
+	model = "Motorola Moto Pad (2026) (XT2575)";
+	compatible = "lenovo,sycamore", "mediatek,mt6835";
+	chassis-type = "tablet";
+
+	/* 8 GiB. This node is updated by the bootloader at boot. */
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0 0x40000000 2 0>;
+	};
+};

-- 
2.56.1


