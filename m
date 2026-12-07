Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665180;
	b=V/H8L0XtTRcm2x/nW5hf7cEJ0BGcfB3vqEtE6fOdO3Df9GcNObB/RmS+u52rVc7OrSkY
	 0nQeOjfS+V4TS+ModuPlE0SYTr5bf7g7IYMBbpq3WUftTFf1otff7PasiN+aSqN1gc1dL
	 Y9Qw2zjoU3DJ5J8MTgd6lbYylbt9BeIQK/vDRCKM4RH4/9B3Xc78+98JOI+YTL4O+8wYR
	 Wlk7A3Yg1vo7UT6yVhsWu9DyNK/JFtB/s7R4JjnUTVwHxoh/VMzI2dUONZ+1UT9r2C5Kf
	 euzVQIZhjeTSN9cqSTvkbnpjMQqrl57iutVLpwAlgNaJ/UuQEDG298oSPjjQk3KJKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w5tM+qJ6GptI1jXQFr0e8t2CeHg78jXEb8EQ09p8cbk=;
	b=aB8vftCVf7u/p+jbF/hbqVk15JJC6RNVqcQybs8rkk2QmZ/OosJp6q7cO/JxXh0xb0H3
	 6Nx6mrigUdi+ua62z7oVz9Lam9asPQbbwj0nt4ReiJidIV+6enoUHVtO769JvyxNbBlgJ
	 3B9a6oy1+xOC6ApbbA+93pKGJtAqHJ9sMA9Ny0FOfVOtieRT47h4WX+by5OsZ/aOmkRo7
	 sE1mqdJd+yYZXihJQdpZTNDLt0Vu2F5CMf+5+uSdNl5+MaJI+Sg4y5ELSOWwYo6bMbYjm
	 TzXbsUx/9qH0QQjIKLjR7zF8jotViOO8LhaCzwBLEq/roAZiPBmJC07h4EDrL+rElHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D31t+JNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3587606A31D;
	Mon,  7 Dec 2026 17:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D31t+JNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1351F00A04;
	Mon,  7 Dec 2026 17:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665180;
	bh=w5tM+qJ6GptI1jXQFr0e8t2CeHg78jXEb8EQ09p8cbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D31t+JNAdl0bHCVUs8XouWvyyNMfHS1YHz0XkV9ED3h+JGq4oihY9jkXigYO5UJWo
	 f932ZOmw7c/htHLhp2OciUtCPyq0/2T+MsXiefR1uqIgyPufCzIx++65x1wZ1v9ZCr
	 idhGtaBnlOz4YFGeRuuZiWbkOY/m1SH7YoK78SnMdRRV/D8RTRMITPPYVYRESzVKot
	 0hffNmq6ZGDNMl/hYsYLaWbof96izW3VdV6HFdoHimlZ7oNsbRfPDr/9HiLP3oUPAo
	 1OdmVLO6zF1VPKdaIIt4jZXFydp5MtLd/jb96mTvgmL/cWf3XlIEtI8I9TZtNNk+Nv
	 1J36/qrQoyY7w==
Date: Mon, 7 Dec 2026 11:39:38 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-serial@vger.kernel.org, Sean Wang <sean.wang@mediatek.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>, Radu Rendec <radu@rendec.net>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/8] dt-bindings: serial: mediatek,uart: add mt6768
Message-ID: <179666517826.1400283.16965853558826846743.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-2-abc364a2447e@protonmail.com>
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
In-Reply-To: <20261126-6768-init-v1-2-abc364a2447e@protonmail.com>


On Thu, 26 Nov 2026 14:39:55 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 UART that is compatible with the
> mt6577.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

