Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928366;
	b=GbNq4rzFLbXee18bMKcfpHnV+UVhl5FwVKkIftwXUAC8xeCCLjNX7PewTSO4lXe8CeMH
	 Yx0DRt4v4wGwmORvK3Vp7YXpI+LGB4itfNpvQsZ9Jo5JZxZ8CyF2viTknz+hCepMIGZXb
	 SSYEVRLmD1kOi1eF2gvjXHybgtzNx92nhuM90GjcpvrTZx2HS2b9vLiLmLj8g1giYn9Bz
	 n8fj3ydvoHi9fbjXd/fFthSvuzjoRjQgwR4/oIfODASQcztFnSfXGnDyZmHhlb70BbaL/
	 cQ9z/Z1833ML4ZswQME0JSxalBvzfohDIYNeuagkyXX5JGRsVswxfCgPoudXPpCItUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928366;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jrTUDQSM6eWCl8aFEmTC6Q35zsS9gkBlGXePcAfGi/o=;
	b=IGDH9NLOORRG0KBKRBTmoDgmsVsQLWrPOVq5Cmxe20Tiy6+agAUy+Zj8avtRa4fdYsEZ
	 Eh49apwIyDN6Iv0Vqh2EMPuXTtdWLsv5eXl8m4vox+2Ondh41VnnMMXS41+yKMGBwEheS
	 W1AvmBiqg6zzMPCvX4wLe/+35jvLM5ssFsiwlgbsV1GGm3dCX61iNjPGi/zxHcsCWVkpG
	 N8AygXhvLKogjJdH5GThv1FBScJTHIV+YdNXPDEQTZvSm3lMfiyAkWyVAo70hPIJnZ+Vw
	 zvYViHzqsVPCrqKvdhuJxfmjI3FMbTjuCgpnY5MeJQitYXN22M98LGAqcNqh0PYjjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqGmbrGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0624A606A32D;
	Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqGmbrGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6582B1F0092B;
	Thu, 10 Dec 2026 18:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928365;
	bh=jrTUDQSM6eWCl8aFEmTC6Q35zsS9gkBlGXePcAfGi/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QqGmbrGvLsOwac2wZ6R+aM7YSoLr1HNFQSOIb6OaN3CooR2BaRPDcBtIGH7WZFWS3
	 BzVh5bBMHSF+8ov0898ve+unmvG7yKiMKMw2P0fssc5zKTXu87abOMdsT+8+pher1E
	 pwyykSJkyP3CIPsoGeObUBhf/iKnTB0In5u3T3Rg0GFebRLCEPj9h/vWS6mwPrK6iE
	 +sJKb6+zgegEtlLRD80Pqms9kOgIdqnC7R3qLVyn9//2u0h2rzK1Lajijz0eNX4nnt
	 F1MbESCgZX7su+RjxqEaztxcw6t/driURSCQZZtHe0Q4KhY+9gkgCybRZJPmKaRcRg
	 F7SS9K4gQ9MGg==
Date: Thu, 10 Dec 2026 18:46:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: mstar,msc313e-wdt: add the
 M7642
Message-ID: <20261210-punctured-babied-2c38426a65c0@spud>
References: <20261210115236.7-1-emfox@debian.org>
 <20261210115236.7-2-emfox@debian.org>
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
	protocol="application/pgp-signature"; boundary="fFZTthrItrZZUrJo"
Content-Disposition: inline
In-Reply-To: <20261210115236.7-2-emfox@debian.org>

--fFZTthrItrZZUrJo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 07:52:35PM +0800, Emfox Zhou wrote:
> The M7642 watchdog is the same block as the MSC313e one: 0x00 loads the
> counter, 0x10 and 0x14 are the two halves of the timeout, and it sits at
> +0x6000 in both SoCs.  Add the compatible.

Please either note in the commit message why a fallback cannot be used
or use one.

pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml          | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt=
=2Eyaml b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> index 33794711c594..67509adb8c2d 100644
> --- a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> @@ -17,6 +17,7 @@ properties:
>    compatible:
>      enum:
>        - mstar,msc313e-wdt
> +      - mstar,m7642-wdt
> =20
>    reg:
>      maxItems: 1

--fFZTthrItrZZUrJo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrzaQAKCRB4tDGHoIJi
0qgDAQCta3d6KTxnnmhrbSnwVsTzaXh45MmoiUk8bveQwm0AFAEAswm6MwRPWejC
rX+OmkqQrQfWPW+J4vOGNvvHVCUDaQo=
=2svJ
-----END PGP SIGNATURE-----

--fFZTthrItrZZUrJo--
