Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884062;
	b=ECb4Os6np3WLGIs4gvrm571t0bh/sSgB21hMRDXg7B4eTRtbGd7Iru2TTmpB/3n9SjKf
	 kKFssRMKhcoMaXinmSd7/h003smn/F1wmguisWuLSxHmioyyl/a6h5PhDzABbxdLCITqn
	 w0l4RHKC2Kd7153CNt19rMSaGPrhAhVqKewduicGpgu0rf5xAt5sLYigB93fDGiE37iPi
	 W7c1At6Xw17pIDcxWl6/XSGvdCivdNkslOVJa4YE4FFLG+q9c4nQjw2ihkQD+gXWx203E
	 YP5W78j76h8NwmZg5tI/pEnr0j6UfwzsOpSLSGQwju1XR7HBjWldsnq33L2NrHlHErg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eP01fEvQrE0cWtel21JcM/MdJRyYWnLO/IMWYZlU2kU=;
	b=c2buRFqAdfKJZZKFVVZdj83CyWe7FGyyr9Mp4p3tnKBY5jIjYqfXOrTbDwAU6NT3uiBM
	 motHDKwZiV3q1HaQWM2UFa0YfIudE2I2Lvno24oohktPB7rgRBKPLkJ21sEzQGlT5KTZq
	 wHw9FnQ9JGBJ0UUZeAQqFiVWkFrmkOCt549gXPvF8J6AvA1iEpYGY45sjR2WpNj70+bvM
	 JJkTq35u7qVyyqxYFYutiBobL0h6ORePhBvpaidjkmZm29wLym3uZmqtawz9PouAGaq8t
	 Oiu7HPRKBrdAZDWK5PpKPWPe9nOIbw/+0mvsxcpd6dFWGjf+kGe8tHd3Q3qItjKEe2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz1kjE+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D074606A31F;
	Sat,  2 Jan 2027 10:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz1kjE+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56A81F000D1;
	Sat,  2 Jan 2027 10:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884061;
	bh=eP01fEvQrE0cWtel21JcM/MdJRyYWnLO/IMWYZlU2kU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bz1kjE+vXfGoxBTjNkQE+vX7Va73C1gte0Rj8Lu2IhxzeFeSCOOfFC0jY7X2zNMRU
	 l2qSwVSgpx19gQwuM/jce5xB+Rzy2MrgLAw1GTHGA1cLoDzMA/3njX36q4rR3l77K0
	 4BBOD8bq467fC4kQACOEj9Q9Xvkvs17DDMKAH10dxGLzvF1sIMn1/G9zD7fPoL+CZ/
	 BC8Km0sJno0omvJflqSDYnj7b3hZiP3sKRzOzuDNLAGdE5WXT1nmX7woPi2avRgbtJ
	 pVeDpRTwT9bkkuoYU06mwmhR/knKwRv6KfFXRj5/bCx8eXJmFwPP6kVO5wx4twa7Fc
	 fXTcoj37+g4Rw==
Date: Sat, 2 Jan 2027 11:00:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, devicetree@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 07/10] dt-bindings: watchdog: mediatek: Add MT6763
 watchdog
Message-ID: <20270102-quiet-pompous-toucanet-e16d19@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-7-5511d03af302@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6763-initial-v1-7-5511d03af302@erikinkinen.fi>


On Fri, 01 Jan 2027 01:45:59 +0200, Erik Inkinen wrote:
> The MT6763 and MT6768 watchdogs share the same register layout.
> All twelve subsystem reset IDs select the same non-contiguous bits
> in SWSYSRST, and neither watchdog needs a write to SWSYSRST_EN.
> 
> Use the MT6768 fallback so the existing driver can also provide the
> subsystem resets on MT6763.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
> 
> The MT6768 fallback selects mt6768_data because MT6763 and MT6768 have
> identical subsystem reset IDs and SWSYSRST bit assignments. The vendor
> kernels also use the same registers, request bit and write keys for
> direct thermal reset [1, 2]. This suggests we can continue to share
> mt6768_data when we add support for direct thermal reset.
> 
> [1] https://github.com/HelloVolla/android_kernel_volla_mt6763/blob/e14904901fe526651e09c85acee63401bc445024/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L114-L129
> [2] https://github.com/HelloVolla/android_kernel_volla_mt6768/blob/a6c8f07203f4878410226437f7e476a5a16d8c27/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L145-L161
> 
>  .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml         | 3 +++
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




