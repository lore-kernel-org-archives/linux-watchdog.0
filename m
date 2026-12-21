Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882739;
	b=w3ZHtP6BktDN8XctMLUzeUKQ0h6Q5LZh90/PEHbV8KxI6/fu9/ymB+SaAAuy0kCjmBQJ
	 hXVLAxjgEJKDsP11+v7LQbhU6RR4cuQvNkfLVy+Q/QASSqCGcb4MHemyW8fSyfklC8VqH
	 LTEsX8H8QPYw6oCm9mNCVOHu6CDP0AAUG+kw6N9EHXczHqL3qqML3QErcNtS1xNGeUsRr
	 6xZ1v9IcRDVqOjXSG0z5AjQ3s5F0JP5epR8Rrz1XDJxoGjOrNwimpPMo9W0HBdbcTNINC
	 lXxvme2zOIu8F58IY5kA/vnZ4XABSj+ZTgHhcgh522XcBtgAeny8x2saDRl7CYeafPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eo6D42trAB3Al/c+7l9m/lOqlR084Q0NnB2hAqHCISA=;
	b=rXG1L4SzqS6TEZHsjRZ04+qGxR+pb6nC2TJ3fqLjg5F+8kWd4iSgbqsA2Xt8a7qSJ/30
	 R1sVpJTq1GnhjxS65bBqdnp91fRXgDefwQTa06UMTRUJvthvol70pV8NA+1krK9ZplHdU
	 U/IMHDp2Ibrlmr7YIlCkw3eLdY7Yf/uRn0ELXbHfVNoWVNv9MM1D1IhwO1fGkOqnvxv16
	 rTRD9AbcNSzWgEX2lsyOB3V5lT116zDtchFFz3+pr2asZgfM5XEnXibfMjNNan7INKtiG
	 Zz1M87kI72hUtjrc1wKHtHDvepFMX4C1Z09fhboT1MJeNkh3xuoRlzGMKBf2/i3MBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEhBby9k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BD8606A31A;
	Mon, 21 Dec 2026 19:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEhBby9k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634951F000D9;
	Mon, 21 Dec 2026 19:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882739;
	bh=eo6D42trAB3Al/c+7l9m/lOqlR084Q0NnB2hAqHCISA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bEhBby9kulLXidW2M4wrXj3oSAa6yM3cmjWyyPb62AM3jm+clpHlTKJiCyt/taooL
	 MVa7iErQZoLf4+35Rf5cyVtpf+7JOfrdDLND7Hxq8zwXTs4J1kzDfbQPjyj4fw9Eej
	 OI//W6DAGegG7wJYI/Qgvs2ldJRec/JdwNCOC1orN22C/rOq6UnIRx1KSrfTGUuUSY
	 mP+ezFjXtJwmQF+An7tMQJvFDVhXw/YFvGY4acWcJvVemXY9RoDib4XWIWMTTRJbTA
	 4jnLM1RxznsYLYdkEyOMF/4YBSy57TumOYiEsqoOkuBOvSmrcfNRVuUSmzpjTKrUtZ
	 w9KYNzXaESc0Q==
Date: Mon, 21 Dec 2026 19:52:15 +0000
From: Conor Dooley <conor@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <20261221-taste-trash-76eaab81ce1e@spud>
References: <20261221100423.4268-4-wsa+renesas@sang-engineering.com>
 <20261221100423.4268-5-wsa+renesas@sang-engineering.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="RSkYOwka/StFRbtU"
Content-Disposition: inline
In-Reply-To: <20261221100423.4268-5-wsa+renesas@sang-engineering.com>

--RSkYOwka/StFRbtU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--RSkYOwka/StFRbtU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymDbwAKCRB4tDGHoIJi
0tylAQDiEL0mRLzACWh4DcyDloED+M4wSaLQEdeBjCH0rTP+/AD/XL5JVvL3G/QB
vyaDU8OJrNG3u9Q3gyAHYADJfSwoSQI=
=2S57
-----END PGP SIGNATURE-----

--RSkYOwka/StFRbtU--
