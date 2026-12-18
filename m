Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570143;
	b=yGpHqh7XE+Q6SJhcljOUfKzH/OR/Mbvo5CGpL+WdbMDbzFRIFqQOMWMRV9G28oUwqs84
	 kj5yJ7i4o4ya6Wbqu3ShT7MfqZOFP7e8xjPRDDlZ1Z6ovVcSTI1fsMQEHnAeQN5zLL3ra
	 34IssPTQVh7IJEWwbjw2j5JrrToMPmEX4fQEpoyOFP5DcCuhAx6Jdt45ccfsNILLfDBme
	 kqqb4xytpiDMxlifgPdiWxCnqkDGUdtYYdSQV343dWjvnKa8Va+tDyDimaL6jfxGtR9Ck
	 cdRH2q9NvIg8sJ2UcI70onyijnJ/Hj7e4OKJocB1yOPDk/RUolGEsJISs6AyG6z7IVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570143;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=94l2QBFHyQJN/dWMF1aQr3y4ARX7rDHp7cfNLyfVJH4=;
	b=5D8hKAbXy9WXjFDIcn0g24Z5jcbsRTMmxe/KRw/BQ35sxGufsrhTPHxCbbmt3ZhQ5mYR
	 lR7xIkYrCbltUbKCFFjOpzm21olkl3x/j2mSCJJNe3NWmcwIgf/TEUC3enAiTHXOjU+cx
	 0I8Btdn7R4iUG7ySfZpeg67zDCdeiaTmrvRJGYVyAqGl3STwlgfqeTvVVck9f9Ge+xpOU
	 +4PxBzVU8+uSfr3wR4ygaFyCqP2WsD6eM/oteYQA57I01zAQCH6eb0f/O8GClQ1kdqE5W
	 QmRgYQBqmoHDz8SKQ5KOJGsI2Ig/1MiEBa18q0PMNVjbomfWXWV2NiR6zFhdbWuW/Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FakVH1pL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35085606A31D;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FakVH1pL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570142;
	b=pxGUvmyHs0EqmLF8RcbZ50OUoUWlp9g37N09pCmvQmw0hX6tRlShDYLWXQk0GEKCEF9k
	 B6g2J3AseUz0z7vl3cldwGWxuefoRieP+fzWGlLR7TEeQNTC9CjBvEAT1SkRZvtgT2dH7
	 TcvvJME1Cv6sTkn9FrtU/2E3lasZMfECK0Jc3fykzMEjpGSIFDSNt+V8KLLljMpduBaUS
	 SGSWmjldVEyjsSczOLrnhc84Kb/XQUExATfUYUOGtqVYO3IJLY8ZJHczj89wdx566XNB0
	 XPs86GDHjS2eVVmUVHijPuQIr3Ky4ahVdSCTF77ZmvSh7SlxpGuCxMTtY0qwTgsUR5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570142;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=94l2QBFHyQJN/dWMF1aQr3y4ARX7rDHp7cfNLyfVJH4=;
	b=Qno6WkBYP9i3DRAruGX92DeFC25OcnmPyDaEXyzmjbi7uqmhOM7xgloInTizTH6mnpQn
	 /LrBU1WEhLCGJaQjt/C979zgw41rDDHpckRY77yRe+Mu2MzxhZ1VJZugrfObJNmAaDPDz
	 F25eoMRKeSAC10NJWTqG4jcbDpLUghRhL6lgtJpHjnivT0c+5VhdEJd3MsTT98+uOS02g
	 N5rBqLS9jtj75KKMQNm1QB7M6URvXArD4YWN/ovRtQRkHLLgTks5BE3Szb5BxPRxSrs3C
	 V1/q3OCEkglzGHN2wd+lykCF2Kd3VLLKQqOdZGdjAsCArVHnIwg+Un7dmK/1bBPPiBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65B8D1F000DA;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570142;
	bh=94l2QBFHyQJN/dWMF1aQr3y4ARX7rDHp7cfNLyfVJH4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FakVH1pLvCThSiRkGVD1H2U9r7zH9VDcsOseV5vMlslM4MCJGRNaJKbi2iCch3U5l
	 yX+8L6SC9NEdxzfWaCHgDsrQmdIiqZ4VnyRgMlx8wJ77/pIoMo3FV4/w3YSxguoSa+
	 TJzsc1Wcofcm+nPYIfHK+dMbYc2PccLIDPBGnZGy/GAAEBfayDxOZDwH8o4wF7tSCI
	 defffkFVoGsB595mNLC6zRE7TnuinGAYVSV0qRBsc/pZxhmGrPZPCkLzLAE96mYnRq
	 sv9qC6Hkd28E7soUaaro9sEf5pXE2P+HEXfl6yWYUE5wFWTtVPM3xqKlwPIgyJ/eoN
	 UlASe+7R2nFgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E55B447460;
	Fri, 18 Dec 2026 05:02:21 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:07 -0500
Subject: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad 2026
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
Message-Id: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=928;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=4bzjWdqHuE7vFx8S/1kza+vFL/5cilJirU2vIYvMDc4=;
 b=0jZTQIAtX+knRkUC/jVrnQ90Z37jmk2W16oPctXcwwIwpu2dIV/ZDmt7spty/S64Rjyqbly+O
 cAgWE1lGPSoAOlwrgjRCzlReIjgYHXr7cLMxni3U6kOKGiMSLnAY0Ge
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
a MediaTek MT6835 tablet manufactured by Lenovo under the codename
"sycamore".

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 180e6e4948e7..dccdc610c935 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - lenovo,sycamore
+          - const: mediatek,mt6835
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.1


