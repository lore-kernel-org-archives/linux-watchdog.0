Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=Pr7R3geggLkwppRwPeedgwIUFkJ5njl1CrZZr/YumVIZIkheTPLgYk1DTSJVXKJUUEX5
	 mf6eoO5bR9t9Mcm7gNNz4gndUMuECdU0ok79Xu9oy3N+csSFOSL7FLHJQih6HIkdSGbhl
	 4vooEFefXjjWhbjXSYhHlLOEkm4NkmQ4jdl+J9le+4ADn6pIDHjQy0GuHllxyzvfQ6e17
	 Z6XTd+qJWlj1QDS6hUOOb41GUFmGSt0Uzu368FjpLtcB1FeSoloAN7brdpodp0WJujQZU
	 YZip+unuyFOM0tKZtwtHvMg/Qg9FmJwgHoaY7i/f3l6rMZ7T1iHzLHGHZRF7iH3akSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ispgZ2hZyJsj994aolE7CpW3nWexXc8mJ9ldLFurxbM=;
	b=O/ZN6vzi2OBYXuXAFvkqDMARyKI1hR8Lt55bOEYr2xhobWPhZQe3xBObbLzG6Qp767iX
	 KLQmNLQdowVIWw+pfsH6gqyWRFgHDnfhtMgkoDXXLUIq/VIV05Xqcv83qc0I0haL/7eJ/
	 7ZUdFVWDMOunIEKbPAtwIcHmtbApEJEUM+dyCOOviNQX3MlCmverOqj3CtUEhog6sATFX
	 s9l9G0lY9N9rBnjUqQnnC7wYs9cQHBnE96DFLEYwu0Z+AEAFYcdPvgyZBKyrI25t7/+ol
	 pfD0/dPbegeHt7lEN/bzB/ZW/t6JDv3BtA0/gwnnaCj3wQuw3FLK8gp6HqOYpb0c+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIa5Mw4w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F62F606A68D;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIa5Mw4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3EF1F000E7;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=ispgZ2hZyJsj994aolE7CpW3nWexXc8mJ9ldLFurxbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BIa5Mw4w5RsW4W2AQWqHKlKEOlF4/YT6zxCGUQFr0gJLK6d2pmfDXBv89kmAeQjRq
	 O+0+wJb/dYwmj2YH4gb80t5wLTEfcgcGiJ6sPH9E5vV7w1JzE7SeelPMRMGJtPNxci
	 IeqsdMomn5kTohKUeBO40i6CLv57jOTECENWZ3ggMYtHPVzvNOZRbeuGTqNsdv8e1o
	 N+W1FmpbLizy6Ov9LbTtZXZJms3vgF9XMim3ozSdE61zs4QUvqYQDuO6CgZdFb0ebV
	 Q0bhzTcguSHbRY4nbfQ4whik2aDnnqaSoIB4Sim5wg2Nrsr6R2kNjLxVfAObeEjHwo
	 +o9mqU4RUYTPQ==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Sean Wang <sean.wang@mediatek.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, linux-watchdog@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/6] dt-bindings: watchdog: mediatek,mtk-wdt: add MT6835
Message-ID: <20261222-venomous-cordial-starfish-e834bd@quoll>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-b4-mt6835-minimal-v1-2-3020a777e8e6@gmail.com>


On Fri, 18 Dec 2026 00:02:08 -0500, Haipeng Lin wrote:
> Add a standalone compatible string for the MediaTek MT6835 (Dimensity
> 6300) TOPRGU watchdog.
> 
> MediaTek's downstream kernel does not define a TOPRGU reset table for
> MT6835, so we do not fall back to mediatek,mt6589-wdt because that
> compatible implies MT6589's TOPRGU reset lines.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




