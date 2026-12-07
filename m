Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675212;
	b=z/X2U62CHTIOoMw45XMU9q9U4kj+x0949AbcAXtnTIu4ss9PoE+PXX7dHFRuZOpvvebK
	 qy+XWWmT2AWlHfmkznHzhmjMsKQOVYnwMWVOVgLfNw+4WrAna/OLsctvtsISo9yadHKYc
	 0rCK+t1/V35QWAezHc1nF6qm/p3XfsXMt2FEeWt518DeHhaR1gO80q3aW3pTS8v1tQCl6
	 Y2fm/Zj7J3YRKzvgx8sGYZQrzboct0rVvEA7EVwb40ijvL+I1z66+jQro6lrRhznALWoc
	 XTBqU0pBYDaY20bN3XRhiUDV4mXfnj9zAZy2p5bTzZuDkKlgYtDhvV9OQyR6DBsvEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675212;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o14Xkdmd6/YQtp2M6Tn4YEG21vTNhIjMsY95DzSu6Dc=;
	b=F0u901yYB7Scnf5F45sXa2GdFhSSaiqZZ03tHO4aU2FDkWlq+lgqhCHeXtS4Nl5g1ytL
	 NHb2636Q0cvOxCbLqG1MhwHem4QVWAvuHEhjWfaRJl1bwWcQGS1V3+4Qm47JhlHhrJ3/Q
	 gco2WYGX8kqx1DlgSnVP8pmTsYa/EqB2mtchT3pNPgR+zGcu6kE1hycvo4pC+Ks2NfS/E
	 S9PjuWvVKUBswfs1p0I0vF5qi2WmXd71JpadMNXEe4BzVPDxdD6ByGOTEUmAkBI9RgipS
	 0mah2zSHV5lH/Ev2XDls3W8Omiyggt89z3k2xpMnRhoBMA5yzX1wUKOyM4AuRy0UfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwfzKPcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA6F606A31C;
	Mon,  7 Dec 2026 20:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwfzKPcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330D91F00936;
	Mon,  7 Dec 2026 20:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675212;
	bh=o14Xkdmd6/YQtp2M6Tn4YEG21vTNhIjMsY95DzSu6Dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IwfzKPcrCX1BhApy7WcdXf+wUk1dcqBKim+PtyrivLclDHBRjI+u4Jp3uz/jApTRC
	 kSBNCv9ihrvE3hNftLGKvH1zwsQ0CYsv4J/lNKX4VrOWYewMpMa5+zRC0egTVDIhis
	 QhSgrKLph3FtY29127Uga+U8xCUqkZtaKqT/FQGQw64USrMdjQezyY6+8cCCKLfLsi
	 r5xDtQvLGPNuOcBvWOqkrK1y/XH+TnqmdZZ05dAJbTsY92hvt3SO2HbACoY5FHsUX1
	 pJAXwDFD4/UTiFdJu5hlhK1RAoh0cUyMhrVeAUOqnkyjZyHw6GvPYRpdVmGTs28atu
	 Wd8M+3ZwMeBEg==
Date: Mon, 7 Dec 2026 14:26:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Samuel Holland <samuel@sholland.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-kernel@vger.kernel.org, Chen-Yu Tsai <wens@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733
 compatible string
Message-ID: <179667521020.3273303.18158291259821725279.robh@kernel.org>
References: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>


On Sun, 29 Nov 2026 23:21:18 +0700, Nguyen Minh Tien wrote:
> The Allwinner A733 SoC has a watchdog compatible with the one in the
> A523: the control, configuration and mode registers sit at the same
> offsets, with the same key fields and timeout encoding, and the same
> choice between a clock derived from the high-frequency oscillator and
> the 32 kHz one.
> 
> Add the A733 compatible string, with the A523 one as a fallback. The
> A523 entry is already in the list of IPs with two clock inputs, which
> the A733 watchdog has as well.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> ---
> 
> Notes:
>     Tested on an Orange Pi Zero 3W (A733). The sunxi_wdt driver from
>     next-20261127, built as a module for the board's vendor 6.6 kernel,
>     bound to the watchdog at 0x02050000 through this compatible pair, and
>     keep-alive, magic close and the expiry reset all worked.
> 
>     WDT_CFG bit 8 was measured on the same board, in interrupt-only mode
>     with a 4 s interval: it fired after 3.906 s with bit 8 = 1 (the
>     32.768 kHz clock) and after 4.094 s with bit 8 = 0 (about 31.25 kHz,
>     from the 26 MHz DCXO side). That is the A523's assignment; the A733
>     user manual (V1.00) describes this bit the other way around.
> 
>     The node will follow on top of the A733 .dtsi under review:
>     https://lore.kernel.org/all/20261126-a733-cubie-a7s-dt-v6-0@gmail.com/
> 
>  .../devicetree/bindings/watchdog/allwinner,sun4i-a10-wdt.yaml  | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

