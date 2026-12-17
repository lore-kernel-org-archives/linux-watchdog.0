Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508801;
	b=GBYHPpaOglVFCWTV/WnPyfyrfBIkz7ucVdl6KQDSeh/JPP2M0oISLud5m5SgMnlG93N4
	 ysk21hxgx6yaKHhbYnCUK+8tFVhyGgMajdS///g1wnchWAnSefIefnu7VICD7lWIw643K
	 JbcwB560k+nsSXvfW03jFdxEHUZAPl/n3XveG0OJGQ3iq+wOEGZhgLcabiAQSymmJ4izL
	 xMhAKPpHsTnJh4HJdz9E5bFy1tlu/IYqAejmJnuscpnv4d8DCOWkmqxEEyTX8SHKWfgC4
	 pfO1M6jzPQCp6G6c2gM6Feg0cKFDziJnsSiYOIY9OBn1tvj420wwqXXFNg+zfMn2r+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508801;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WGBvgp3YANV8zqZ3JQP94C1WDsj9193OTXDbKRe4URI=;
	b=IR6hPb6+4xy9tNMLXe1RvpkF7Ob9SOIiRJoZnbCroPVCnR9SdJkOKTxK2SMkZBEGtijd
	 ii564f97KcO/9uAb/ckZ/iwJ+lY8xMaKBGHVY8QINBlVv4a3yn3sTL3dWkSG9bHTZPgZ3
	 LZoYP8CCoT9L3YhLoG/LdLz1MKG+8DKVc5e+2O56rqK39+zJglQ125btGbARWINtwLgv/
	 ryaMvCaUXfLjsk8v1d24CMSpy7KKvJk84FVCsVCPK+HZNLE7Y4/pS0TZszUdWHhNbSoaQ
	 k1TI8FIlXXnTws59xtzaChAgpcidr1Uz47rtCFbBkTdt2N+ZX0GIFNkzEkTVCxl+ubQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=NervqJD8;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C0B606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 17 Dec 2026 12:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=NervqJD8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=WGBv
	gp3YANV8zqZ3JQP94C1WDsj9193OTXDbKRe4URI=; b=NervqJD8EjDmMFivxtRf
	HO1xXpt5FP+NdUASWPUUoLrqaq36vnQOPx399nv3WQ6F7OiWCPIojP4PKL28fO/W
	I84Nz+pqWp+0bvKAyYWnnm3gfRHj8arTFC30XiS9KOoDBzkW9AmJ7js/PmTxMtzK
	x6bHetQy6ecG6a28ZvCVc/B7dv2IDrKXDZvv0PvUkzvT3DmwWLLFEBr2KPafbvCW
	SaKkzLg4+/VMrnTF/u8yiA4fP7nVanOaDrbHuc2jpqr703gJb2PzCOLp7UySIm7K
	Ek5wVtKnf4R7+YgGMP7oivN4+lWnh7uZ0+xBLJY6tdrpJeLKvgOSJlohTbVkkW+7
	ZA==
Received: (qmail 2001531 invoked from network); 17 Dec 2026 12:59:58 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 12:59:58 +0100
X-UD-Smtp-Session: l3s3148p1@4alrIdNihoYujnuN
Date: Thu, 17 Dec 2026 12:59:58 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org, Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: Re: [PATCH v2 0/2] watchdog: renesas_wwdt: add support for R-Car X5H
 and Gen5 SoCs
Message-ID: <ayPOvkI4tNA-9uyv@ninjato>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>

On Thu, Dec 17, 2026 at 12:43:29PM +0100, Wolfram Sang wrote:
> Changes since v1:
> * patch 1: added tag (Thanks Krzysztof)
> * patch 2: handled get_match_data() returning NULL

Off-by-one :( This series is v3 and above are the changes since v2. I
am sorry for the inconvenience. Shall I resend?

