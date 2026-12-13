Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180629;
	b=10TTFhQb4NNF4S6DzQ2mLCECwsZGs/5CT3gj43jo+wgvlyNNifIpA0vq2wHtONbG5bJI
	 dZOY/VxuX1OSWIe6rH5mfVNSqqhm8p3o3G2rftF5kboZswM6E5B9EBNor3RESCUqYOPWc
	 zpHA89rxJ+QkKe+1d/kXJSQDH3AiYlXWc6pS5+gHh3B0H75yYM1YVd5AI62vxiRxvWF5M
	 6+buSzNFtVgVaBe5+sPVAkeElQznqk0m3DSC3buZOlcYIc0gJWSSHyXzG6dViFGQRpL+V
	 GTxVPmUOkY3kuDEGYJuXH/wYO0phj5A4e2ygIBQYbl9PFQy4+EvLCr6idxrBJ4Ktm+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180629;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NVIuwtVfX3+0YCOKGdG3znp7y0oOQRVyScLgeVApXLc=;
	b=jAPZmNqM31BdCBCxpwYHocpU2J5+htQ2icXMgBK/SJvL2fIP2yaonuzUWt6J57WeaPbc
	 ZqxZ+ZnxH1QXfgETp6+aITDv4TtqXDnA7SyvTWLjDnMKpB4ii87Z1/4IXCllzByNyRzGU
	 t3VmhgJb6VMpQLovgixEg1VlKZcDL+27l8sCUmHsog0JapmT1aK8plg+w81goPUo14J5F
	 P18xP0UCle1tPohAQmc4QCvhyiO2w5Cxme8ukWmk30XyQnZLEnfFFqGRcCItlPBecSc89
	 5XKMVSXT/g7CSSGNG0BIdDVeAgz3prK9THq3iuCx5oBSYNYDP416xBhVczDMPyo3onw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyvQ+Ezb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394CD606A339;
	Sun, 13 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyvQ+Ezb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180628;
	b=EEiLSse3OeeanQNFJwfGByPUmi7aaXzl9u1g6JMArQJ3f6DCp7R5/0j9H9h8AoU+rysZ
	 +xcYvwGc6JJA1A6S9FK0gYHO9OnoxPWqHVnmkaS1fl/QVLTXV+7R6MqVjquZGCBR+otOg
	 rO5NmP9iavyfbO3tABigJq1fpN1LiNJLJxI0abt+i7PJ6llt48Re+YRhaajq4IG0NlRXQ
	 Uyy+RJIoxgwqUpOtRyGJLr4EE1XKiny4mR9st1IbxbM4/+Lqjj1KoAIkaFRXlXyQUu0Gc
	 uJq3T6YOwwujun2m/nJE8wQxlYKc5d4catfSvkoZjDErQWaNouabp6UB2R+cFaTslGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180628;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NVIuwtVfX3+0YCOKGdG3znp7y0oOQRVyScLgeVApXLc=;
	b=YZsTxSeW6oAxvoORTXhUl9C2+ylVjbyKigAIip6rn+fIuvLLVaxx1uHToGGHl7EqrMCW
	 ce4lnsT4MsjrIocC1+2K0cxkf1gY13cAfA+NeY48CGIDeAeEkhxhFTCBq7iM3nPaf5PeG
	 NPzHR++Y4MzBPRaFWJ9lCCPY3BMBbd60DedNHLaNVmVKgeBN+HDkWqBefr5OxZwnCKPRe
	 OUeXtcFvgVcXD/AyAQZXTOza4z4ilm3/CRIOw/gE2WOjHX/dBfpumjYIEeYIpbvjy1fPu
	 t4b7POtvpx0dOk06zYlhTwEiYf5+i13mm9TBXZRamKANDb4IiE1j9/Z+22+aB/VcDDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69C121F01562;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180628;
	bh=NVIuwtVfX3+0YCOKGdG3znp7y0oOQRVyScLgeVApXLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EyvQ+EzbgWawcHu2OMZwtbqf34shoW1rUsBQNQD7+UQeDdCemUn7g8ompEHFlymSc
	 CJSe01oOkt2Yd34g4WCZmHPnxXu/4rLI9Ysg4DnrIY84V145czVIO6Q/Y1hx5L2ihF
	 7bY2R8aXtXR2xsl+86Wczq443oZsKuNstbffItT/TYjYhne9e7l5tq5J+e7/vV/TpA
	 IiHiNYokL3AOVs2dwgowG4LXFqukxoUGfJuZFizuGu+hAo15vTxH0e4QWuPeHVobCj
	 XadYgRDMIiO83hkNwxyI3hQrZUUU6BXU4ZkYz0W1xlpaSSGmEdAD1P6dufrwmNH6YH
	 wln448HqsD5Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ECAF75358C;
	Sun, 13 Dec 2026 16:50:27 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:27 +0530
Subject: [PATCH v2 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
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
Message-Id: <20261213-aries-wdt-v2-1-8c7bb9d40275@yahoo.com>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
In-Reply-To: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180626; l=992;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=AP1XgJrPCwKClPpP+cvYD4M6itidAuADkFLINoVqiHI=;
 b=wH17PtcB4jErFiPgXfUcuk38Se8f0E+5SQI/Iu7DUV/ht4phyEJTaABDuwS0y79/Ijh1KFxPS
 6Kqz+QZUwBRDFBoax5Z7IvBk0Op8m2+mZlTZmFPoUUcWH+IPOcrER2W
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add a compatible for the watchdog of the MT6983 (Dimensity 9000). Like
the one of the MT6895, it is not declared compatible with the MT6589
one, whose TOPRGU reset layout it is not known to share.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..9dbb4717a7e5 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt6983-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt

-- 
2.56.1


