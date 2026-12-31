Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760776;
	b=2IQMNoMgHHYTPHaNUlSBR7vuGgc7ad5OWiQ7W+Xp0SD2y+KNz54mxJz04kJQRCBSEMlc
	 CANAGIPC16asZnrcbhadBQvLXBXR/uuIgRHm5au5cLwSB2/LRhvyb3vV3dj6S36JrcRpw
	 6htrglzrLRGSnQqfyf0FDXwWYVTpDcI9HuwXC4xDnMMi3wYdCA1nmGA0ru3vKOmzxgwls
	 A1U7U44hRk+h7U0Oz3/CHytzjQNziWKm1jiRMyWk4tiX2dpW7VQhtD97s86FNpv0MvU1Z
	 BRQjLAw0ftni7VMS+OSCXJh/dIkN9nth+TbJwwl9Zj3D2wQUACXW8tu/50D3/KppDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760776;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=16ENwQQTL5FzF6ZxH5l7kG8GCKFAqnICkk88lhVnx20=;
	b=fBvxYrVEn2LJVX0t2GDqcJsic6524Te2nK7t21qDDxFDPiRqFQAShM1zRRQ2Qf3fs2nZ
	 IxWHu+zCfYpmWLeqGsz+oigzRaOGjGJ4k7OL7cyDDm1vmm7f4h8vKDO9BgcUp1gSq3H45
	 nTnRTCXJNZRMl8NiaOdnPLTg0uTbiRIsMhtSs+4MeoM/xUKeP5fmA/8MDt1YuvjqhkyPP
	 tacxTXFJTVcp8wT/LwKaMIGBVv/NbUxda3SqNldX4do3oTZNGBHma1hBO8/NrLirU8Opf
	 Y2hcNez8chpsS3ad7v0GqaE8YSBTb51/C+fG9mdz4dZLxATaAcJm9+s3W26rlFDaBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC9B606A693;
	Thu, 31 Dec 2026 23:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC9B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id BC6B120226;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 07/10] dt-bindings: watchdog: mediatek: Add MT6763 watchdog
Date: Fri,  1 Jan 2027 01:45:59 +0200
Message-ID: <20261231-mt6763-initial-v1-7-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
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

The MT6763 and MT6768 watchdogs share the same register layout.
All twelve subsystem reset IDs select the same non-contiguous bits
in SWSYSRST, and neither watchdog needs a write to SWSYSRST_EN.

Use the MT6768 fallback so the existing driver can also provide the
subsystem resets on MT6763.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---

The MT6768 fallback selects mt6768_data because MT6763 and MT6768 have
identical subsystem reset IDs and SWSYSRST bit assignments. The vendor
kernels also use the same registers, request bit and write keys for
direct thermal reset [1, 2]. This suggests we can continue to share
mt6768_data when we add support for direct thermal reset.

[1] https://github.com/HelloVolla/android_kernel_volla_mt6763/blob/e14904901fe526651e09c85acee63401bc445024/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L114-L129
[2] https://github.com/HelloVolla/android_kernel_volla_mt6768/blob/a6c8f07203f4878410226437f7e476a5a16d8c27/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L145-L161

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..b8ffd6f8690b 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -52,6 +52,9 @@ properties:
               - mediatek,mt8365-wdt
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
+      - items:
+          - const: mediatek,mt6763-wdt
+          - const: mediatek,mt6768-wdt
       - items:
           - const: mediatek,mt6797-wdt
           - const: mediatek,mt6589-wdt
