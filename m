Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019816;
	b=5NxndbDiYddkmLQmIx7/n+NO8oVNqdATACKI+TBkhBDTYdEKsVjW7BQtAeSBgnarCIp+
	 FULELzOtgg/33DhLIQr4CzPz8qYDtTvx2/LZj+BEX+tWWQ3hnpasbpz/M22FERZmuwdeg
	 pZPZetQoSks5rj8fkjX4GfwFu4yr5EY+Wu8lLTpcTZg320wu9WW8dIGczNFCw2OAQgntt
	 DysaQlLAmoE5tiyR8khPyzH50CjZ87SbS7Hlp/pWfbNeW526LSH5mxcrrEzgrQ+4EUYFh
	 bkSs0orxzRCGpmoX1LjT4xL4Fq7LspCiO3WXsIdFNaUVPxCEJ0Iq/aPf2vHhGyLGslA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
	b=2idHqqEvqS0ZphTJF4aZgxcZ1jyFBqJjsHGnxOvgyT0v3AYbBkwkWzTrob8Tg/ITUxGl
	 UzqsLgZvE57TrM2utb6xpWfx2GTGhnwGwVUfb6VetOHgmJP272LJumNSS4GinlrEbofKL
	 MVq4Iqa7V229cKbpDH/a3npdwOPpKdOK3EGgRQcZBEP69TgROirMIu6d4AskyBQ2Oxhdd
	 Jf+ViN9b/Utzo6dh3p7Vvn635BEQCJzT7OjP0mAvBPZO1Lmd0RuBO868bjbEDxt8LzMPv
	 W67eiycvBJnVSXGcDJiy1Vi31B22E4vDKwYasEAtqnVNC0YZNlIJy7+6AkboIqjOVcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7q54ZbC;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE002606A333
	for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 09:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE002606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7q54ZbC
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1114174a12.2
        for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 01:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019815; x=1798624615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=p7q54ZbC9z10yMZdXslMj43mKaeNgvyO3YAViOs4a0Eze7Y3jLtFBQtHLwDdIUPyzI
         cdMZiyUN6EUcdU9cN8sXbR6W/Sdry67yum3slMmJ77hg9+dnu9fSGKJ/jlYLxyDXYbqV
         myrWAb8PxyCRDXP1KElnUutD4ilSl+ZZOnb37W1e7k3WdWmcmh0xuo+XalgHZhxKYxTD
         BYIHQg5FQngBxOKJqN29bSd+3BbA7eUtY+s/CdyOBDvfcCWJZmrahgQJmTXokYNSDVWC
         LgywTgJytpREYbvJn/ITyi/Du9RhkVhMid5NY5WoFCaP8fLlpLgm/jkaSKIz5bXN7Hpx
         ELQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019815; x=1798624615;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUO3DX3SQWnZlg+YRk5O1PLW6WEkNs0GJAYFy6VJHUM=;
        b=RaGZSY4nFhpYT8cZ7leqBLmQhEWAaGCi387goMXtBudK4TE2R/RzRggXedCNVQwJbu
         LoaBm3EaTZ0lHItz3qz0UsFfH50A3IZLOV6Y2dgKTmtmHCZtb7RmQdRpgFVYjQLO0dT5
         iI0LjUa/KznYEkpkG+JBwt//Ugt4c6Kv2K7846hd7petUO7HIz7gNUm8AXpsBFq3UyAY
         JK0gN72Ut3QEefwFWfG6DPRwb2eu2KZ46jtxu7e2EZ62ujLJf0oOHSiU3Ysq/Gj5BCk1
         lbnBxm6RlO58orwsvNRL9uHEfHB53eOpxx56ChSqk7Hj4Flh+kpeyMcUdjE9Z/rVakNM
         HElA==
X-Forwarded-Encrypted: i=1; AL+hErHC+MFWaMwVG/KjzchKr16QDnD0rDzPmuvUB1l+A+B0ovhLDFHqRxZ5ygmmI1bSwsFJRZIqEZZbj6I8WXU7yQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEAncVxgJKA1s5tWwto8glw4TqXU5KXBnzFgZb5uN0VlYPQKN7
	3ENolUSChLHMV5SsmXtvhBJm/ncqxMrahgbIbaL6PMVT2XVcYDZ3FH0i
X-Gm-Gg: AZFdTZde3TWLUE+yHixcH9SYmUdle1vu8XoAm+C/LPNo6L7pX6SGO9ZZxjKv/V3I2tz
	iic+T+JUSoqrsn3qvbfN/7+EhjwKlB3S7Rj6GuL0790ZNS7mfbORwhVv7GrojduUIMmauih+f2m
	qb9KJd7K/NLzuZjNR52uZ0WRNE05jh2Ru3p0RdS/7DouEImG0KJmjVP98QAh8FmoFQ2XHUW0sVU
	oR8kJuW/53dOSwVtA7vNr2/AIv+YPfOZnGjb9ZNk0uOZuBfM/YfN5yOXO/ah9AvYHAU8iOCUr8D
	e7zjnq4rDcKxHzZj+85+3KrEUH2HLU85p1SFvgwz+rnN/pvrOfm9qc8GjLLLpBNU/gjXE8MqHXB
	YWZ7n9lICGMTACiJD9dFQbBwGiq4/vPJ5PYHmpYCVK2k5MQcA/yNWQ7FgxveTUeUt+OUGMTjfoW
	ieEzWOh79SXWUc8gcfJIEXH2HN99EsxX6uGLN8vx6wnkBz9oge7UYRha9lwNVcxq55imyPZfUSv
	t4LIg0Z4oeV6JkK2W2XqFgyG/36Mltrcx461ts5CpPm9+UQhHn7DXahDzZXoUXC00Z37a5tQVUA
	w0cEV3MEvJKxxPHC40jpO0vNcWlRRq7/H4YCjzEuu/sCOfies3kMfY6elyZemPQ=
X-Received: by 2002:a17:90b:588d:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bbbb5bf91emr4518964a91.30.1798019815030;
        Wed, 23 Dec 2026 01:56:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:54 -0800 (PST)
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
Subject: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
Date: Wed, 23 Dec 2026 18:55:27 +0900
Message-ID: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Patch series [1] added support for the MT7629 TOPRGU reset controller,
which made it incompatible with the mediatek,mt6589-wdt fallback
compatible string.
Additionally, it appears that the DTS patch [2] from that series was
not applied.

Following the same approach as [3], this series fixes the compatible
string in dt-bindings and dts, and adds `#reset-cells = <1>;` to dts.

[1] [PATCH 0/3] Add MT7629 TOPRGU reset support
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-0-c124bf9ac273@gmail.com/

[2] [PATCH 3/3] ARM: dts: mediatek: expose the MT7629 TOPRGU reset controller
https://lore.kernel.org/all/20260926-b4-mt7629-toprgu-v1-3-c124bf9ac273@gmail.com/

[3] [PATCH 0/3] watchdog: mediatek: fix mt6797
https://lore.kernel.org/all/20261110-6797-wdt-v1-0-7f07755b6074@protonmail.com/

Akari Tsuyukusa (2):
  dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
  arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add
    reset-cells

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 arch/arm/boot/dts/mediatek/mt7629.dtsi                      | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

