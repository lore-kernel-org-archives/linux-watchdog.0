Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761360;
	b=N7D3sLrxk/iuNnFTy1BLOr8YYvyWCPMhk01dU2U8GRrX4/hDyAyKeqm9uOaojggtyJsy
	 9rYS1867w/oaqaCkNmN+su90N9pot/xms0e6ZKAIS8Ek2UpM6y1WUZ0thRza6TollAS87
	 fe56G7KO1PFiXEvRnJYSw7+laQdzufUVVwNZKtFoKiFQ4YERR7r22qkTqE+R/AsmfPVe3
	 Gmv7Pq3msK52oqKnU7DOy5tc8zVNRB5RPgFbFTmGzAQwoxzVpgCqwTNpFZgCnbc/X0khq
	 23z613mmYiqZJkGP5h1RbfZlxLdvh90TYFS4kgJYSU9HwgFQEwykmso8RHywCc6mFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761360;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YFnXl7FaqgITzPAFhpaLlPqTXhSmcokyjKbbA2ar3Wg=;
	b=afHiKUDRQxZDD6qKCHyjfuRS711vtKiUZg77R0nIEd0YRH4yZCzpQ/XsKb/f6oLJfP1h
	 8VtNuO2mHhR1htIPyg+Y72J1JY8LEUENOMgiU+baXaZSIBVbTSi7UIYzOxNhqBgEI7WQT
	 f9Z6L+OdkEyb2EyJpi5PedhlpQcZmjlqK46X+RrMT7ZAzkIR9MDMbtIj5gU+pDvSSN87C
	 EifkupeP47UOiPG+Q+KkecitmGVVsuOS+hFbTbMd9hAvnE+mtrUBfS+nVIMQa2GWb5ebF
	 92iYd29xxfhfL4+X+Ye6W6pCx4S8XZ+XLjfhJQCWc+obJXVKkgz74zXq27d0+ILAcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF88C606A69B;
	Thu, 31 Dec 2026 23:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF88C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 37F0D20232;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 3/6] dt-bindings: watchdog: mediatek: Add MT6878 watchdog
Date: Fri,  1 Jan 2027 01:55:46 +0200
Message-ID: <20261231-mt6878-initial-v1-3-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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

Give the MT6878 watchdog a dedicated compatible. Using an MT6589
fallback would also select the MT6589 subsystem reset layout, which has
not been established for MT6878.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..e502c95e6d93 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt6795-wdt
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
+          - mediatek,mt6878-wdt
           - mediatek,mt6895-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
