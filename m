Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150808;
	b=11wJrsarL1xml28d+J+TOZy1faUf+X2DmyxyeLYr459gD4eboa3a9s8yt5hSXP48xffD
	 ycKhyBAoVrRncVbf4jG5TONmzp0+Cf8SgHxbQABVIji3lNdFCA6jByHsrRQSzuFmZrPzC
	 UfhwhkCM2OOxBI3qwbdKBMEqWcfm6fL7+JNhJdLf8MGNmOvuAQHGEHiuiwaTzirwfc8T6
	 j1zm0mkFyo42zCF2m8W5hdIg93yd35Yp1bmr2tWh2vPpCExdZlTWjJ9ACLzmMQqDo4JfE
	 7AkgifkmWzIaCIfN7inRKb8d7A6l0ZQjjvQUPeC9tQQIKtHUbehBcrTf7RqowBg9mng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150808;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GG0l3srCfY9VTHhoiSNVGK6pdLJdNZ18UIpydhsInGQ=;
	b=4O48idxWikdpjYhxZm9UOUSj5dzRzWHLGdxxO85H+WEkBgLiK0s5L4WerI//uBsghHxO
	 6RY3a8MnMs/Gq1TDG+NP2VdQQ3fo8r0+eWOwySrBrEnh6g2uu7hPm2ynyWDiv0NOitVhi
	 fr4U4REWteQrnX/3tFEWUQ0opbL8l/5yjgmiuq4tjreEakkbH74pF7pWcF3MgRY1tSpuq
	 ebAxn6Z5RrFMqFsOqbd39fVRCP3TmQp5MOI6N0o5MS9+drwitHofCxyO9aSx4BVbTeSGt
	 Mv8BhpQnGNJZ5KjOKXkJKpkPG+eHIjxn48X8L1LSZVQjNARAiAcARHuk5j/J++mr6Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km6i+n1q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C6860A6F6D;
	Sun, 13 Dec 2026 08:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km6i+n1q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150807;
	b=AZ9zbCt7iKhTrtaa9R9em8TR8osHiNJycE6PTIvVPhBKAlshwuMnxpmtympAdyamuna0
	 io3R/kbzcNwc4p0rdHgKuCiLoBFMRidMi1Z6wN2o6/JWvfW15j+qrsFNAy4KB3mrKmpMP
	 thN9WqWt++PXMDuJWSQzOV/l8Cbaa7SzyFJp8ZXCQHJ7bVjeA7YE1mc5/AdetVyVqIn/j
	 I4cokUeYJtk+Ny/RJwemu/8hjXbtcD0oCr7Fl7lYOcePtThhL5KTrgizWPFnRwBaMotgJ
	 Phnh5ZFVPKx3/+GetjttcO0+klhmu9lHAWF8XTVhcHl4YmBdBBXPHkq0ZOfuPWrZFMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GG0l3srCfY9VTHhoiSNVGK6pdLJdNZ18UIpydhsInGQ=;
	b=N4sTj3puxo2Ku5HTKrY6DKqD4MlPKjAXpkGZZ24wMdjapxM8clLzjEk0kRXsKqggC5TP
	 YoaIS+CZ0WKr0/OJXs01XCn81HFz4/hvDqNNG/0qosYJDLz3r4Vsss8kMGQzLxZcSYkXW
	 ynO2mPDQ31lxuttusMVw2nh86uA8ypKwXlhZLCSR4hR6szNZ1Ogs4zDNPvKtuzHRwY8R7
	 0RDhMhpL6z29jd6wLA4ZzPyg9/0cppyJMY/zlEGijn6CWGSIF5nfr+obum50ZwXzjsUg3
	 HvxibpboKUZU8zV37J+4m6w4ikcSATyHT5sERgqeEcos9AYq7Rs9agSm/w4EOi1oa/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 544931F00936;
	Sun, 13 Dec 2026 08:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150807;
	bh=GG0l3srCfY9VTHhoiSNVGK6pdLJdNZ18UIpydhsInGQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=km6i+n1qQo0LdHETKnjJvaFKXrMNZUIsG2XmUCCOJSnbE4P631hnnoFckjYLF82Ar
	 SnlfcROfHK/p5+ING7T5utzUM/ADReH9scdhQ3U9egDYHCI6i70SRCBJd0IQieG8Pv
	 oYtYwdBW3Pdt+x1nWohK2GbU/dPTfR7F/uIr1I0wpIt16hpsJpAH/Zj3NK+oBgCit5
	 x/Pza6FjgHoNv8ubyTT11bLeWgrv7d/WAu/raG+uURuYwU3Sxfj6dFdYi81l3TLggT
	 zlgY6Zft17ZSD0hDDVEoxmwmUp18kSVCPaL1THbZOvsSUwA0tab5gl7uR24FkXGbLH
	 fzNqA1kwRF+2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D182F53245;
	Sun, 13 Dec 2026 08:33:26 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:26 +0530
Subject: [PATCH] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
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
Message-Id: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyQ5AMBRG4VeRu9akrSF4FbEw/LgWSFtDIt5ds
 fySk3ORhWFYKoKLDHa2vMweKgyoHet5gODOm7TUqdIqEvWbi6NzQsmsgQTiJJfk+9Wg5/N7ldV
 vuzUTWvcO6L4fLHv6OW0AAAA=
X-Change-ID: 20261213-aries-wdt-108be0ee4590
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150805; l=1054;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Raq3T9nrEYhCpF8htvut+Z6oRE9i5HVqiA2I3i3TgIo=;
 b=sHkAzdJov66PDI7TcYB/aWR48ofE6iH3Jab6K+uBbG5cGxPFgQjpG3wDJtHDoW47WgeUqUE5o
 2MbeoTOjkdlCTk0GGY3h4LsG4SbfihkCXdODfeHtIOwf/mhlWoev3l8
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) watchdog is compatible with the MT6589 one.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..f5840cf6657b 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -42,6 +42,7 @@ properties:
               - mediatek,mt2701-wdt
               - mediatek,mt6572-wdt
               - mediatek,mt6582-wdt
+              - mediatek,mt6983-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
               - mediatek,mt7629-wdt

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-wdt-108be0ee4590

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


