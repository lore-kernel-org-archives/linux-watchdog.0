Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761199;
	b=DKziNrG9rw0q/ThjBx1ixY0xmZ7rEj6upAHmgBOTtNzzLMv6/17w7e8M8yMbxrnA9hTB
	 CvNilkAvmsfhbYHEpptnqUDUQUWhh3aT8t3UtR6ogU7H2yUyjnlAzCHs5TuyNKncue+yS
	 jmTkvLLVj6mhg7Bc5NgseGiXRghWEqZDa4ivSW8+w2L4CLnmPV3xLMsSBJvtJr1U8Sm9o
	 kqJWQ7kbW3Q2wYjryP8TtkjeFuB+4lVJrlW0Cb8PtEH56LlQLINpldns2hJui85iKpqHg
	 kIx9/fRmhpzgo9LCxQ50oJPl91VbvoeK/cP9+2yxrpm9WIEy2m+UkGhX1pfN36BG/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761199;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lpuAB/7Tt1kyH5LKQbcqI9s+mArWZeroBgmNLXJt+oI=;
	b=hI4ES3BKbcC/WZVk3xDZmOfeW9Ws5Yn4nBRTJJV29XNmJDpRYGW5sdlql4TlGZLDyd7l
	 iQo30s8XK8PoUjp6hYsdO6baFUI8x+vf7/RPXjMSWa5sy4+DpUaxp3JJCAvtWWHrXoOMb
	 eeW4wfdQjIDO+AoNBNfZtfXQYb0//nXj9oshYvJg2nzKYRVA+U7oH1xlaXa9KgHlMrxMF
	 tdmybKJuv1lL7egjTkS7o/SiiR1KIV7bCkCtVrJR6s1oSLoGW6lAjtKsFVYEhJrB2bCMF
	 TnaOvSeZsuW9dndE6nPXMMyph7du106DU63o5PSiaQKv2gSP7nQ7PPcqM+dHYjo5PZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E06606A69C;
	Thu, 31 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E06606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 9B9CE2022C;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 4/8] dt-bindings: watchdog: mediatek: Add MT6789 watchdog
Date: Fri,  1 Jan 2027 01:53:04 +0200
Message-ID: <20261231-mt6789-initial-v1-4-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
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

The MT6789 watchdog also controls the connectivity MCU reset. This
line sits at bit 12, outside the range of the MT6589 reset controller.

Give MT6789 its own compatible and define the reset ID for the
connectivity MCU.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml    | 1 +
 include/dt-bindings/reset/mediatek,mt6789-wdt.h           | 8 ++++++++
 2 files changed, 9 insertions(+)
 create mode 100644 include/dt-bindings/reset/mediatek,mt6789-wdt.h

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..4581fd269498 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -24,6 +24,7 @@ properties:
           - mediatek,mt6589-wdt
           - mediatek,mt6735-wdt
           - mediatek,mt6768-wdt
+          - mediatek,mt6789-wdt
           - mediatek,mt6795-wdt
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
diff --git a/include/dt-bindings/reset/mediatek,mt6789-wdt.h b/include/dt-bindings/reset/mediatek,mt6789-wdt.h
new file mode 100644
index 000000000000..909387e68112
--- /dev/null
+++ b/include/dt-bindings/reset/mediatek,mt6789-wdt.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_RESET_MEDIATEK_MT6789_WDT_H_
+#define _DT_BINDINGS_RESET_MEDIATEK_MT6789_WDT_H_
+
+#define MT6789_TOPRGU_CONN_MCU_RST		0
+
+#endif /* _DT_BINDINGS_RESET_MEDIATEK_MT6789_WDT_H_ */
