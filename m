Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=mE/1mffDpfMOBLpxwm46JckywJywwn1UnJHqSYs9bZH8ks09MRDeSt/jvyr0YAMZANlK
	 moq2zDwGsYsRFBkri5lCul6tjT/AtlieDT3Yx7lODDlQIz095E7+G66FdVAv8R/CKPDca
	 OmOq3wGSOvRt178IQ/dqxKj1Z7MUHd//YfJcHGOnFKZM1YO7G7SPkocCs/K8zEH2RiOsR
	 +Keh3eI5e3NyOY1S496HY+Z9PwJ8B9mythmdUKl29Gkq2jUxzUHOI1uF8BdYBskZ8jS1g
	 wdApJO2R3IWDuUxk3RwbaOFeStnY4xBhtwdDa37zmdl4LFc5PLXp7YUykPfMlFIPGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OdXt+Ez0uFNxKvS/DOXfGQecrtAeELmZElJyMpNjZyM=;
	b=XjfcI5em9rRWCzK52vhZ3vmrAUBraOBOE7SzNQGqfk8j0CNqunsPk2F6sd3F+8c4tfCO
	 pi2n2+pikdQhonEHQN3AbfdhVuYXKCyrG03dm4lNCRfiL4dS+tXhmsstz1jdKxqHzq6GH
	 f8ZZ1iah3YX3c/USA/AzAXpHZ/gIeIu1vFYh06mVW9wVaDKQ7H0m25syzk2Us8SPbRmPR
	 9/5yz8kJfPJ8LH/w77uGPCzIQzWXa8d4yRyxYgzWhVoj1f3GLTbCQm4xhXayafluYgxRP
	 kLjFReSFncYJR39suBVYPDn7mo9arBC+/fvbQW2RyJQhLvxgBoHQd3yYtEwZXSrSkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EPgyr/Kh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2310C606A331;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPgyr/Kh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9F01F000DD;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=OdXt+Ez0uFNxKvS/DOXfGQecrtAeELmZElJyMpNjZyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EPgyr/Kh8OxXimDLyQaAaG0aQfTvIJaPGIKCBGFTUYbchIkVHQnuMIyyGBi9NBoQ3
	 ZwJDRcmAvlK4UGHRVyZPs1GoQFqIECFavHsYe5sw0piP2Z8eVgT3hCZWN5l30HV/jQ
	 +hffRFnborGNE/TpbC3rlKyTyTcODEaxHNL2sXxTgSxgYAEhQvLvuK71B/l0mI5/YR
	 ysoAgrkaACRzH+eF1BiDSN7kZ33UFSLuRfYs5l8WztgnYtGl+s8nAdRnk5D0EtK6yS
	 wl5QERC04yPQ+7YQ9fk2pqwQcuDEs3OAnfgvRzMRlZOIBcUfWmdgh40vpB/ykTxZpt
	 T0Z+EaapmQPZA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Add
 MT6983
Message-ID: <20261218-interesting-woodlouse-of-sunshine-bfdc7f@quoll>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
 <20261213-aries-wdt-v2-1-8c7bb9d40275@yahoo.com>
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
In-Reply-To: <20261213-aries-wdt-v2-1-8c7bb9d40275@yahoo.com>


On Sun, 13 Dec 2026 22:20:27 +0530, Venkat Yadlapati wrote:
> Add a compatible for the watchdog of the MT6983 (Dimensity 9000). Like
> the one of the MT6895, it is not declared compatible with the MT6589
> one, whose TOPRGU reset layout it is not known to share.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




