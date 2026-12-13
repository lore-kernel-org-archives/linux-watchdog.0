Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180629;
	b=h4WHKhF6kwvN1uaWrYKvf/4+LPI6Q2IvY1BtJJbqH/yvh80Z1/jzPnEqDf8cFCHudd8f
	 neSJpLAkGL6tak7F1DMgiQpiluqZIivUA3tIwBzJwDTtQCi5ISSUQp/1x6wVv2xqczQ03
	 vdhqJiOQ+qgxWFzpfbx6jPZ5SOVHpBFDoSstpB2fhirFNATBzB9U60dQKSuZ+uxsflqv6
	 aOqysiSvAvFvlUGsJ0Ity1DAoeKwIFgvu8r0hM9/LMxogTPOa0PJ3T3F9X617n0VzRwR4
	 jCqyk9EfD2PT4HBasBRq7MTvYXLQHha25AVbGS+mz7GVcSvmhUFwcp/QmT0paykFmDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180629;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HjC32Z39W4DVYo657yXnoSTer8mrxO+Gb+QPA2zXZvY=;
	b=TRhRaj4sDSgLfk/WAbnxTQpDmzvZSdCQrjdahJ8LEh+Lwnijo57I9XXAhGoeivg1pVDn
	 Jon9lshGxO1AAJfIfbDXZJ3pOIZllcR58QQ3njHf4u+lbfI6aJ9tNVjkKiUhgC2n8dO4b
	 0nf9OgLaGlSyPYelI3rHx8n9onfLuRC0TMdsijHJCwJo+lAElJTzn20T1N2CWO2HUS3/L
	 9TidRRuczbhaY1veRlzmMVk6vnzVdsdi9MIG7/5r8lmk5hrwi+jbHDMdUyC9bHg+LziEo
	 WYNIyCJuTMW41r+olFs0Jartv9UNvVdyvVH3J4CHtRAZ8kjN/Bk/H33btYobnz7TGIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYi027UY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2382606A32E;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYi027UY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180628;
	b=gXf3Bs/UxukWYfsBkxc2e+DWluLKmm+TEiTLyjp/R9ZlyCCKDp+pVHbdA7qBSaw0fp7i
	 VOTKMsCqNCsO+IN17KlUgK+aaDs6OhtvbJJv0O/xJxM7GD4tfRkrDWjVnANkiaRtLVkFi
	 xkyGMnCeXJQPcGnSpsJrfXqTnrlB0x212LLTD80lJOGqLF2RpUS6zb8EcoUf1tnlXBW5C
	 7TkkV25NQz2kaHz4azRoc1TF6ai8MK8h3TyScLX8+wtuZF7sLmclJicHo6J4Q3aN9Ukdt
	 pF5WpdEWu58VwjaMVZkHZOMGPLgIH1/Jtyizd2pxzaz6ztWoAZv21kUgRA/nHLwcC9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180628;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HjC32Z39W4DVYo657yXnoSTer8mrxO+Gb+QPA2zXZvY=;
	b=SRLDnRA+JNufQZxUjKmEKFZuXbvHXOcPM6WXU35rBO/2N5FIk3hV4PqJy98wY/3kNcVi
	 e9S32O56xQJYpFENZNRv9WP7/08WKiG7CbXiAAoNfT16kzBCxzgasiQrV33SpEAV+h1gq
	 V9UytF1SPrUbKt8e4a8mPslJAUbpJb5a3g83JGHG++ZvW6kKdi/asS8VQ4ev1BhrQUDsG
	 VnFf8o2lLPUMdIKFQLEeuxOxb5fcoxJQFvvDbSG2b6YEKe1H705xO9HpSxoWgLVKqOifB
	 XpJSvIA2UBm3bLbeNz2p0m+kNWVBcpEDG+NU/XOKqhweLhK61GGwPMotAscxM7Fb77Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22F791F00936;
	Sun, 13 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180628;
	bh=HjC32Z39W4DVYo657yXnoSTer8mrxO+Gb+QPA2zXZvY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JYi027UYbMUG74aaaa83cGJh6gE/zR3VxqUcVYvHLlKCZVpLxtzlNHR2jemowFIIv
	 awD7ztBt/ze1SyZ5wnyyFKwp9w5RnV9mvpY7rjQX0a1VE9Cf5gRkIiEFKE+axo/Xgr
	 2Pngij+z0dx+AE/6H+cB+lC3sqm00+mfNAULDcGzLpOwNIxZzLkSRtjcnmvMe85ADb
	 /sL1bGUDNV0TgU9ER2fV2u905xx7pPYVLWnO3q+pLDQ3sMBZmt2mcgV6TtudZZe28E
	 lZTzzgI6/DPVDAHgn+PkxOwdMDQgvmnyendZePQO3IRQoheB4HHYn+b5ZjnXHJQrQW
	 WdTkgQxtOFdZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A175053576;
	Sun, 13 Dec 2026 16:50:27 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH v2 0/2] watchdog: mtk_wdt: Add MT6983
Date: Sun, 13 Dec 2026 22:20:26 +0530
Message-Id: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NSw7CIBQAr9K8tRjA2rSuvIfpgs+rYGJpANGm4
 e5C3bqcZDKzQUBvMcCl2cBjssG6uQA/NKCMmO9IrC4MnPKOcXYiourkrSNhtJdIEdvzQKH4i8f
 JfvbWbfxxeMkHqlgD1TA2ROfXfZZY9f51EyOMaBzaqRcdSkGvqzDOHZV7wphz/gLfN5sStAAAA
 A==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180626; l=1303;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=e+oqNRuWxPAIgXjuEu/Ob5e1E5DpaE6ljDv63Cft2Mk=;
 b=RVi0yU385lpBsZRyedLy8eVbzox2uBlbrSxNwRlVnpzfsVjvLluWWvWrazU7r5WiQe3bG10It
 te9VvBQmcqlBlfZ534cYvTwy5Zbtm+xRqj3BV/rajwz+/qWynmF5Ssv
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the watchdog of the MediaTek MT6983 (Dimensity 9000), as found on
the OnePlus Pad. v1 only added a compatible with the MT6589 fallback,
but the TOPRGU reset layout of the MT6983 isn't known to match the
MT6589 one, so it is now a standalone compatible like the MT6895 one,
with a driver match and no reset controller.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Changes in v2:
- Standalone compatible instead of the mediatek,mt6589-wdt fallback,
  like MT6895 (Roman).
- New patch 2/2: driver match for mediatek,mt6983-wdt, without reset
  data.
- Link to v1: https://patch.msgid.link/20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com

---
Venkat Yadlapati (2):
      dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
      watchdog: mtk_wdt: Add MT6983 support

 Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
 drivers/watchdog/mtk_wdt.c                                       | 1 +
 2 files changed, 2 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-wdt-108be0ee4590

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


