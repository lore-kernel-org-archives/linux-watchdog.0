Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761276;
	b=CA/1ItAUc6PFqpBtwDT/XnxiMOveq/vlasUbECpYIiNz8XWR5BQoysIBb5gq9s2bIIR5
	 E2ui/8BvDquRcm2lMffuigkctIJgh0OdzC3FowfwVDK/qBGfqC/ysjrvFQnSh0LQ9m74G
	 i1lDFlnDBc4H05JJRrZvJu31m4MjQ08IOkvqVi0QKzqxklxcfXzMjHLhVLDnSCEo1nzJK
	 hEe21ZOz0Ht1UF4KWNOgvYw71CIYKAmp7SUEYq66LbqdqjNh0VoaYE08/Ci0wzKbZQKfl
	 t7xg4ycR1ydHK2UC0Vd063P9Ajwsw0ZqqKiRClxiymSJC7OIRuoFpjE7rUkUPGmkTKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761276;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UJqj2yOMT4wrZY6/SRsaCz9Suobq3aJUixMSOaYdfd0=;
	b=DQTlH3aeNFoY0EdNmVa12ldyZPrlu1j1WdJ1rekvqlKrujAlpw6FYM/BtLgOQXGnAmh+
	 L7ewfIPux1nqk6Y9/TLegM0CEOqdF1tlhc3mBQVwrpoDlr48ZjXgn+OCb0GV4tsnr3sLP
	 kr7A1vZyNAxmrm7gatSbBKT5/vfCBRwVjCIr9xmYKeuTq6aV/MT5YWz/xIje/PQd6oWpV
	 OO278dO4XUn2yvZy7S9vSXs9wpBkDjAvu0dCGzdmtIBZuf0qbaNENByzHBW1t0dBxbgE/
	 1wkC/ovb9Ub72nIjic9UJM7Ck0QpUyDWD1CZdjlT3MA5Bd1Hva4yE9OpbaLuYrO0Y9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFAB606A69A;
	Thu, 31 Dec 2026 23:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFAB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 18F4C20229;
	Thu, 31 Dec 2026 23:54:34 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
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
Subject: [PATCH 4/7] dt-bindings: watchdog: mediatek: Add MT6877 watchdog
Date: Fri,  1 Jan 2027 01:54:22 +0200
Message-ID: <20261231-mt6877-initial-v1-4-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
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

The MT6877 watchdog controls the connectivity and GPU resets in
separate registers. The MT6589 fallback would select a single reset
register with a different layout.

Give the MT6877 watchdog its own compatible and define the two reset
IDs independently of the hardware bit numbers.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml   | 1 +
 include/dt-bindings/reset/mediatek,mt6877-wdt.h          | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 include/dt-bindings/reset/mediatek,mt6877-wdt.h

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..70511c8cbe98 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt6795-wdt
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
+          - mediatek,mt6877-wdt
           - mediatek,mt6895-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
diff --git a/include/dt-bindings/reset/mediatek,mt6877-wdt.h b/include/dt-bindings/reset/mediatek,mt6877-wdt.h
new file mode 100644
index 000000000000..f042d4dc8d4c
--- /dev/null
+++ b/include/dt-bindings/reset/mediatek,mt6877-wdt.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_RESET_MEDIATEK_MT6877_WDT_H_
+#define _DT_BINDINGS_RESET_MEDIATEK_MT6877_WDT_H_
+
+#define MT6877_TOPRGU_CONN_RST			0
+#define MT6877_TOPRGU_MFG_RST			1
+
+#endif /* _DT_BINDINGS_RESET_MEDIATEK_MT6877_WDT_H_ */
