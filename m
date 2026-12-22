Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934857;
	b=kiYSWQRr4o4pZmErBlvTXwqzsXLgES66IEQNiDUs71C5QdT+tsX2eSwIIlt/IgKWBDr/
	 QHg77gwwfQ07x5eVtlb1vZ1N1puPb/Drc9MzNotzK/+alzWk1x3rMjy7oUh41KzoxSsTe
	 hM6+sErHJNwwwE14vmsX3XTMneXBFo6Vf0NNeju+Qk3L50cXTGF2YlVHk2KlB9TNFmSyj
	 11hzpaPN8hF0uceu37vaS7esE7Q3+DoPOb68U/0tyag6wkswVNzZ9Fvv8QLrinG1LsDKS
	 m3OEfhNuN/a0xaRSx9U4BBgvrASTPnCB2OGlCl9lGApqoBfrQyE+eZSn9xN5hlw2zWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934857;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l/sbcwMrg8nAzcAKI+VENYHOz52dOCwOIJEZ4y2eZpI=;
	b=DJPnzIVEgA9qYuXArvlCq4ypNv1DmT8Cx13agu7I5c6ajAS8e7q/qI0h4wMLEv18NYVa
	 4RD5FOrdVd9I9QN3YDra2s4usUbGUECOPxnVWK9AMeBah2MqTY8biAPCAh90rJ319ln0r
	 N886U5BLvc2ShWUvmSK98QwB8aprpqPOcAjD33JdxaGPkcoCY/K7dWcktKR/g7Bb4fNbS
	 e/sfabzuems6i0iSzQPmRQunFI0WFkFDvOnZZuaYeqf4dRgKXofZjz7vLCAhYvIZ+PEm7
	 3gv7qRi/C4VqM6mm3ox37uH+ETisdD9lbkPdVg8dF+NHpEUlUVMfKMYzKUrJIzF7iTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D006606A337;
	Tue, 22 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D006606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfvH7-000000005LP-3tTd;
	Tue, 22 Dec 2026 10:20:52 +0000
Date: Tue, 22 Dec 2026 10:20:46 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Yang Siyuan <hsyysy@163.com>, Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] watchdog: sunxi_wdt: stop the watchdog across system
 suspend
Message-ID: <179793472232.162685.10946289177337190571@makrotopia.org>
References: <ece4aa08-fb86-4f76-b4b8-a9351a71df14@roeck-us.net>
 <20261118005048.385059-1-hsyysy@163.com>
 <164e54ff-8a1f-4841-92eb-7fe1b7815a64@roeck-us.net>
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
In-Reply-To: <164e54ff-8a1f-4841-92eb-7fe1b7815a64@roeck-us.net>

On Tue, Nov 17, 2026 at 08:24:27PM -0800, Guenter Roeck wrote:
> Applied.

Could this be marked for stable?

Any s2idle suspend longer than the 16s timeout ends in a watchdog
reset on effected platforms; with this patch on 6.18.y, suspends
survive normally, and it applies cleanly to 6.18.y and 6.12.y.
