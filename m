Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019818;
	b=pKskbS2xjJ1TENSlfp6UW/nJKhN9DDAFHwDwuKckSIKlRGNd7v1sOKmPM04O8L3NTFTF
	 zWXpMEk0GifdDD/gnhktU2//RSkFHec6m9g+aYcjE1iNMhGAURK97aBb20PmQUaSj4x97
	 Ox+vAtM37/dl/SUpUDO04J+YEvAkI6MT0itflqX+HgJXgpylyZEpwzp6btWAmp6mcNEdO
	 EFzifAV/qTb19isEESnvwZl/mQzgRWnLkZOl6jwRmv4S8QVo551/T2ojwGT/e8bBzaKPN
	 aZpJOtRcJXs/jxu1eRXitDkoVlyWTqVP2VWU/pzJZvXc/Ps72lKcmc5TPHB2RLAuwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
	b=Hh4OEPt/q23GM2ykc7GPNhwRLFDQq0QIo4/L26citA231nA0GrodUsnNhvaq3Y1wTkl9
	 3vmEt/mI6jw4eUS3norUYBKbYYDUpg7c0o+iyo8O9CEndEWFpRg9y4imC+LzIIeyPmZ8y
	 l02ZlgTYgxgl9iZp+g9uy42P+KFmF8wpI3Vwnal6dFmqMODwOJEJF4ZqgWdT2YAru6mB7
	 a2FfwkdLa3h2kVBTrivt9JjjHv+9HdD3SQecofVElsMgqZbrCjXi6cZkKmqw1eaL6YSDB
	 bmaw1ReshtyGJl5CVw83a4jfKICxbWmSdKaeZCK0Bvni0jH0LVirw9WNLTx5zu5qfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrzusiB7;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5618C606A686
	for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 09:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5618C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrzusiB7
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso829668b3a.0
        for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019818; x=1798624618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=HrzusiB7z6cLfIEp6NOEnZAu34jYwKsJ8XUuxupbTzuGtDmCUQJcup1NtAF4a1XCUg
         hAbthu4zB7whgckV3yPLvzW8EkdyQbRupe2fqFVCjxAUJ+eOU9JiPIDKm6CvxPi3Yg3f
         ugWtHXCTnNO9DM+AFwJng74HQ1xiWa9G7q7bnT5bptCYrGIJ7AK95Wz0JHYSkZ7jPS55
         6roo2Tekk+OdEuMUfDwAVJz3MXdA6OmneDKiAKPMPdV03CTYZFa11p794nmXodHdMwXG
         InrOueHkmW6FpQuKXmUMZyD+B+zlorOiTmZHJxnQshp5Y0rIOIVld+ln+tOe4qvulaHV
         awbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019818; x=1798624618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=YOXH3NojjW7zjj10bVvwIlPU4ap61CeT0b0YSP4BZXqZ3xuOf1msbDY2FL3F5TBOu5
         DqdBN01Z6PrnP4Mua35GUBWrajgvWI6Q49lEtScRVDY6hpWXGCdtIUj0EE4kdTugKgYC
         bAgpZ0nZb9T/PI8t+o9Ob8qr07TUXR2V/2wrjbixrk635VIrebrF+2zFkIlAo3ollXm5
         hYdGUluxJ8RisQ6+fmIRZmdBlApHX9WOHS0HyoCFop+ftXD0aAHNfGfetMQuQ4argHhy
         3AG6wcV0zg8To+chRTz5nPdBO6tU1nlu98q0yg+3ImsJX5ryUxKH5kZndNzqWdoGSpj/
         Psyg==
X-Forwarded-Encrypted: i=1; AL+hErEHt/Ew6pF4KfA7vfIKAJl0MFXCkVzG/zQqn4Zt0H2oS7jKTnJTYN4YbZ4ayS5fiOylqOa2QW2KjUcWEwvBIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFF0xAHBNmRjaZndhG3plQfVHsNvxRG7JG641prEWFEzD8FSGto
	xMRoPB+fhqjTuwdCe27II2WVGkxWf2NgJyR7vlrTapp74pMSM8X9LWeI
X-Gm-Gg: AZFdTZfiIRdIXr2VfPV/tygoQ8QAD9LaYHEjyK/eu/VFFyHcmXXA1JE0yMumTtrzp57
	BI09WUaJ/Hv7JJvjzxvCFEWMlguznscs1fbFrzYHgHtFD5TzfDUbs8wBF89xJ8oTXejTdnJDo+9
	rh1/ictqYALtDQ+fYWxzp3IrgIu9YKvG6JatNxMlrtazE3Ek+btEPoRC1SIQqZ/8IGDc8bcB9GH
	GzFOsajI34VFroSg6qd05+q1t1ozIMvCCK4KLHw/1H+5IytlK+agrn1riEb2PttD8rh/tOC0LCX
	z6+s5Mf7EIMEgRxAZWnqYMjRn6u8ggzfPgK23BnAQg8AyrPKfWeA71KqEUSq/ckVKyh/xOMFg9m
	72sQMVlW+Ss7B7gvba36ctyvaEN82YesObiMDp9cMChXwwjbnr2Q7L4BHZFvn/RRmJmkpEtRQ7w
	wldmyOYjR7SvtsmEMEMLNOTiCqlmRU3iEUdNjD2S3OXdT6LAsCE52UPFaMr85UDIkUAOPK8DIEe
	eQyM8j62zJkEpVw8ocVCvjQDnDda+FEpSi4fSqjEvxG1MHZetwa5ZJZT8ztQMsq64WGQJOLvcPK
	WowZKZ4SZpcwWy0WpB7wyZM9BMFPteqnSBD9+g+3PlIB4QLi96TMr9XfciEKcx8u
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr4602082b3a.11.1798019817663;
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
Date: Wed, 23 Dec 2026 18:55:28 +0900
Message-ID: <20261223095529.953352-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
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

Since MT7629's TOPRGU reset layout is not compatible with that of
MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
controller support") added dedicated reset support for MT7629.
As a result, `mediatek,mt7629-wdt` is no longer compatible with
`mediatek,mt6589-wdt`.

Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
fallback as deprecated.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..7bd7838faeca 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt7629-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt
@@ -44,7 +45,6 @@ properties:
               - mediatek,mt6582-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
-              - mediatek,mt7629-wdt
               - mediatek,mt8127-wdt
               - mediatek,mt8173-wdt
               - mediatek,mt8188-wdt
@@ -53,7 +53,9 @@ properties:
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
       - items:
-          - const: mediatek,mt6797-wdt
+          - enum:
+              - mediatek,mt6797-wdt
+              - mediatek,mt7629-wdt
           - const: mediatek,mt6589-wdt
         deprecated: true
 
-- 
2.56.1

