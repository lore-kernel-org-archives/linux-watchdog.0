Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797570144;
	b=KpivPjAe9xGLCu2hymlI+5HCzMa+mf8AlEySPePamt8Dgl6tV7JeitX9bFFmSm8dD5mP
	 ybLuC9AlktNBMldFSh7+lINwyO/6zzGhugH7S5bHuVottmJyQb4Qm+P7rQTphSQWGOAqk
	 FL6uQrjPlVw5g97+hPE2bnH98g8z+6vATsOllS7uPUTCOjSXw3xDHEeNCrAOpL5eWHoZ1
	 pGsC7/2y9TrfacSVlUMEx1PLlrNlvuu5VAHDK3scIsGrMTKWM5siJgT+7xvlWQazjqnYn
	 zo0B0jWR/SqA6SQ/jq6PYDQnq/CDmwxPqOSUVNQRh9RibXLLFZdx6/Wrx0YEWUi0fkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570144;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EU96WTnK3KES4yID8us4ZIlg8NlFtYJFvtSyPS2QKIQ=;
	b=3JOD0+XxzRq1S9K92WlvNvrW70sy8ncrxWDWiIazNK0cHhZRCzCW9nBItK1w9HXpOB1S
	 RBEmzQGre0OfHOrQnX2/F0Iem19RuFKJ4uWOYMy7Glzbbc0fTSSaG2/724Om0qYEez8vX
	 8hiMHXAem6dH8acqjQpnftNRyJdjMO6lHkGpxH1MN/HEs8nCr3aKFXC/meOcvrySWLWgv
	 E9rPRU1UYnM+werjnVB/PPPLSvXaz6Qf9f7Wqr4z6jWvVGuynY1ZLODfGoULScneSBrY7
	 rgQ7m8WYNsHC7x7Er5+Ea6nWAqMZ3nucDAuEpRNhTt/UlHujWSPOVHlcN6jVClyrViA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKqpms7j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF732606A682;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKqpms7j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797570143;
	b=sN2CZXnOwmYk1HHLjkj1uVqv1J9SJ3mar/cicYVseZsJxt56+Shynn8dSHcWeWgUsmgT
	 Dq83DRCjs4tK5UugtOrjrif0kDSFLt0LU7bs1mvY8HLLhhZc5ZC6Q+ijcDR2dDCpQCGca
	 fUG5/C3UcjLcH7AH3Qro9GrljUBxPSuteX7rFXbduFFggbHF0FH7QgxK7cnBEkmFBwYLi
	 eY7R6H6GuT5kPMWmeNGklfTf+bY5KcxK4hJ+C63hFhjuA6dOLqcY9LaE4eoMTwtPvPGvl
	 tRjGTR74dpLcKR3ymp54B1c63uJaf75r0OoVmFTBWhBLqDePkAD6oiKmBcGGMFXJuRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797570143;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EU96WTnK3KES4yID8us4ZIlg8NlFtYJFvtSyPS2QKIQ=;
	b=cYqJhJHJQSbPNdB4QDNmdTOq+YjJnHaeXgjpQ6305s689PN0QzCHQ7Jt8/DuJ7EC6iFa
	 ktCfZpvL1Rjwqm83Zu7Y2d7cQ3+FKntAue1CDiuUzy7+vl36oQ41rXWycBx70SYu/Ewzq
	 qncwbkZfa8Fjt9kn8rD6ga6TPbAfi4X46wWs/agUODH9NeP38o1hxc3GiA4frBOBsAN1Q
	 dXGR+UJAN0ZhHIVP8EO6OU3JSg52P353Ru/Rn7bvdcXe/i7J36WKLcpKiByPUTXG7LZ7y
	 bCqadJwk2BuSSGeo1p0nFy1yuQGnY0MND5nDUcMQ2HixueZyhWzTZGUUPPxlTP7LkQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15FB01F008B0;
	Fri, 18 Dec 2026 05:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570143;
	bh=EU96WTnK3KES4yID8us4ZIlg8NlFtYJFvtSyPS2QKIQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eKqpms7jcxrcY0UhMSPlxY49/BK8YxxbWi8kup9d6NblK2mmuxPzU8uQGwK5qZbz2
	 fQp7JmhoUee7SOhDhFFyOgdT5X3bZBYM7N687Tj59EsUN6TMGDWqpDY5AfebXu2N1e
	 2UZ2Rongiv6pufiei6H0EUNcHD9LNVtbVG2Q83r+uMBUPCTibniUsp2x9s4+RydTSF
	 tM//EwRolF3s3nV6KYsIffwOSQnar4KkKK2dwRXCGH+yDQEZV7NESvY53kTS4aGsT0
	 /iGBWbyjPh6NTUVcmeYXHrf4RW/D6JzOxcjtG9nR6myJzYEkfdzO3vNKMWJ2g+EWQ0
	 9hZG/4dghQV9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94790495EB;
	Fri, 18 Dec 2026 05:02:22 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 00:02:10 -0500
Subject: [PATCH 4/6] dt-bindings: timer: mediatek,timer: add MT6835 system
 timer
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
Message-Id: <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797570141; l=821;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=eAsnH/RRemW+pL6hhmw+qaxSpljwZVTIi14zyVL7stE=;
 b=/q2cOaliRwGl1eUvgGMjBX+iJZRE9v/RV5AqQ6OY2Uj3fRA2XAyPnuhPom2+IB+GZ+eDsIPuZ
 9rA4QHkRprADqS4+6FQ6N1TUV5Da7ew5wArq1b3loifwG9Wz0Qerg9D
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

The MediaTek MT6835 system timer (SYST) is compatible with
mediatek,mt6765-timer.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..d46878e6eab3 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6835-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.1


