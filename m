Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912423;
	b=EBBM2xa6kiaGHhN99FcRPiQS2MOWULESCH8JdpNYIMJdENwb9E4jNINgjZ+8hq2+BxLB
	 n6d5cyZri4GtGzViptKNMj0r2AGCx8+auLgYjpBWA0Zc2YXGoH65vuKjeHBnfYYksJrz3
	 7vLxixEfsuEC5cCZB38x4OHqd8FH/W6ZwQudOYV5dTI5pMIzmWwyM2mdUtPQB/aOHvJg6
	 5OhEgYdSF9zAqj8+MGxiv/1WzyaBBZ44yYZXIt9rLVEXzL8F4GgGXp9C76B0kWF7sZkFk
	 gqJDomIEA2wm5TnlbLvRrxPgodv6AUpGJvVE8pGPwHX5j5c608w3rH0SzRP9R+auCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912423;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=OXIUOCtIahwPejQ7Vp9FVR0Uk8wAT3Qs7w1JWikUEDM=;
	b=nCEkxzD/XwxzyZ86PxLUgPXIuD/OpYhRyrdKlH+5WObv6d3whif1rUUmh5cB7yVKTSqQ
	 dyKrfioU1tlm0sgEJvunkK/r9yI6LGc6yVMYiPF/ulmB9DccsIUmn+iZKVtqDbSeB4Xzw
	 iUjh8fx08IPGfpfBf/YQDeKSzwFxZxlcu1iisaCDzgWeKT4E5bFXHGPQV5h/PI8azv6yq
	 2Kr6ZhP5Um6naZ+i3J2Ahrlmx4bnu0Ql9V9Si8A3uKLEw34exC001R9NrBOLlW3E+5ihv
	 nLZH7d8CCjwu6eK1wb2ZVXF5gUv7WlKkMA2/8o5vTKT+2EZGDEIGjBY9yNORtZOHz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Czf4/efA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90858606A32D;
	Thu, 10 Dec 2026 14:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Czf4/efA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1390F1F00A07;
	Thu, 10 Dec 2026 14:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912423;
	bh=OXIUOCtIahwPejQ7Vp9FVR0Uk8wAT3Qs7w1JWikUEDM=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=Czf4/efABiIN9DAhJWotJWg2d2u3GzX2jFKv1k+YzuWAMsLRaH4fylU2zyDGjkst6
	 TV7P/gizcTOg4t9U/cPHV4jaIzeYEqb1jK2cD78zNLPbNfoUWW8spJD/sL90SWkn9c
	 abPA3TjpfOQ4Hdtnhk3MNZDhfNwdgAELAKCrslc7IzTV2RMvhqI4FZvUqnoWECjBIp
	 sFKQJmVMh/WdGSCRTsADXxmkJdHKY8um7vClUdDNEphO4qNUs3RXFsov+0lf9ckPDU
	 DGVnrRzqB63Cv0BiKV/+sBGQWP2zI1HSgHEzA9iN8BAw55Yx4eZegbCH9vVmz3AwQg
	 DInTodyGb9GPg==
Date: Thu, 10 Dec 2026 08:20:22 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: linux-kernel@vger.kernel.org, Daniel Palmer <daniel@thingy.jp>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Romain Perier <romain.perier@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
In-Reply-To: <20261210085155.7-2-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-2-emfox@debian.org>
Message-Id: <179691238851.3053546.2139369289143895920.robh@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642
 watchdog


On Thu, 10 Dec 2026 16:51:54 +0800, Emfox Zhou wrote:
> The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC runs off
> the 12 MHz crystal; the timeout is a 32-bit tick count split across two
> 16-bit registers and the current count cannot be read back.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../bindings/watchdog/mstar,m7642-wdt.yaml    | 38 +++++++++++++++++++
>  MAINTAINERS                                   |  1 +
>  2 files changed, 39 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.example.dtb: watchdog@1f006000 (mstar,m7642-wdt): reg: [[0,520118272],[0,64]] has more than 1 item
	from schema $id: http://devicetree.org/schemas/watchdog/mstar,m7642-wdt.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261210085155.7-2-emfox@debian.org

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

