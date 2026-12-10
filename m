Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873219;
	b=fGjoUI6hB+7osFKcVJ8pIgMAutxIUl/tFRSn7p1KM8DIe+RQaZDY7mvdPWo39PGG9Kb3
	 sF+3jwCOTQ9ap8ZItzqFHPfcslxdz0md9zPQ/lRnrk7M+Bs44Qa0yv1kETOPsc8YnDuwf
	 vzCvAypzkKsWg53jFO784izxzog4P/bdzH9s9kwa+hS60DDu77jI+/61oV41zki6xM3AL
	 0HykBPT+eZj7jXyfMcqu0BEOlCt7be4qNVfDnvRM+iE7zd7/8UB+z59vYCAqgDceVi/rc
	 DAo4ghISmN2W+6XEkyGo/Ywajydjuix+345opjHisKjpc3O6o5U6cxakSuTYyblUNkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kaeYXiVUHnm1eSdjy8+R9cR2W4mSthMt677THxEicsA=;
	b=e+Q8cVaOfFbx8gO9eJQIFvdYi0ViQO5O9Xk+ZLHbXwY7q+I7a4ohUi5xtaqGMXAo6Eoq
	 jVCMagt+y4ZUpv9Aye/tRzlXOSgrDkFMeL1EgoiMam/6Jt0P5SZVTrrAPbqWBaqGEg+NL
	 9tHhor+SOtJ/rvWNJPfXSg7ZdjwSe3Zz6fB7Mj5sKDp/RLvqjIWBO2o21kpZZXHf2WZAn
	 ZP93GYeYQfHZYthDqUohA8cX1SSQcyzVm9AIDvwdIzQh6RZK5KfpKIT6uGTlwCiIfKeVK
	 ojzv8aNgHzUf5VxBZtqIdVz+AaVTzWjQW2cLk1QOK/gSsKN4mGxqGtpc1EmiGoMv17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekfVLeme;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EDF606A31D
	for <linux-watchdog@vger.kernel.org>; Thu, 10 Dec 2026 03:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekfVLeme
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce174c97d2cso83719a12.1
        for <linux-watchdog@vger.kernel.org>; Wed, 09 Dec 2026 19:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873219; x=1797478019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kaeYXiVUHnm1eSdjy8+R9cR2W4mSthMt677THxEicsA=;
        b=ekfVLeme9qujbXGZNyFly0zJC8Pt9Myeih2Sil9PSO12EG9H38ScSYlEJFloF+4bpP
         g1Qco1XDDK54CghQKZ5qh38AafSWoc1BqwhPhjhhSq2DJCACvm7cpFsG0ZS+hS9wzIbI
         Byhu7WwDbA/HnX1qYb2havaqKyDrCLLApo6Ow01KRhRDCoAVr/y1z1ceEZ/sPFsYCzri
         lgfQkjTUEzKFTD6hwsLSOAE6ZAdQewJgATIOR811D3b1WXAUP5SIU7kzn4UvTvetfn2A
         AH7IFGRpMvWAEMKVRttmR3sXBSEGf10Vy/d8E76mPJuMjWGVOIVriXI5ELTYE1jTmAFN
         Qttw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873219; x=1797478019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaeYXiVUHnm1eSdjy8+R9cR2W4mSthMt677THxEicsA=;
        b=c6rD4YUhF5x0c+iNysFHXLs3m2Qs3aAL5+cq6q/+hlvJvaGOgZtjX72JYrHXKXiNs6
         wxWqO3L9HBD9CKU/NH6/q+IldS7pLcRXrp9UwYGF0SVuLaOeyNK1JimkWHwK5+d9uk8a
         Mt6KcldanTEYlfrxAtPx9Um5aFTmi6VKDwXQLBes5oSXtNbp5YdLTlx8+h7dUyEYisK+
         PKCR2JtJv4HYGB72jpYljxfGtkV3IntxjSGUt16o7l5OdGS10Sm/MMm07/HjG5o6CcRp
         JUI2kamAinxh5oq0OXPpprTPfYG43CQR9sMt5bez9V8DbSbumUCb+r8xdUTuiJC7ELAF
         q8rQ==
X-Gm-Message-State: AB4q+uFtP5YBvQueV/eVW2tsVlNf3wE8b+B8jJ7MDOwrLDUo1BtVjX3T
	b6+lcRd5nHs5ppmpyfs1Nuad/fWqt/WeBKXiibObKmYN5inETdyJoGLPs3ziaQ==
X-Gm-Gg: AZFdTZef7W2wrEGkBqvKan5VOQUusJGhPwhqS1PPgY/ETkPoeDYbfITf2BLbVXb/LpE
	LZCU/yYu2ewFgeqNbU3T16yU7E9GMDHUn9uvExd0wU+xGwGTck8ctYik58nAjBnwgz1Gx+ZTwmr
	lxeCUEH7Ji95m1P/GEM2wlAvbOHV7EL21vwsJ0xN/rfFZfVPeU4YZ1iXvaC4ePQE6HISFoj/8XA
	KrPdOI0WD0stBL4W0/3vUPzLNeUSFNUJDcps+Z8l+86Gb8ffcFMZIXFkTRpd0xJ/G1H/NPh3pNt
	oKvbQkdKS+CTcolxzW90PBOJjf4uyrUf/UlLzPbS49MsfEZbJzZVwBhmJQqr0TRYPvglO/Gc78a
	UupcI0opG0PYZmlKhYkjrCuFdLeACcZSd0JSWr6VYnwzH9Fe2XQra3irzGyJSbzgFFwlbIh+pT5
	XDqJ6gdJzKescz2Gq8IWGoHSzQuws1dPb9wXFgg9lBk/BEQa22PPM+V+xAfPrZc7ue1P0Hk/UJp
	bndkmknxydpaznEl9zYMj6t3gm1VsuNwWja6xntGXNN2/MT5Ga5AUSOazChbexF5zv+z2KxE0/c
	ziohTpx4vWbQjOOl/B+o0qwBeYO9nFtIq3+/ZVbQhE4oyHvxBuU1T7KexOLR1EBeoM7JaAk9G8y
	kB8J6DfcYu8ApS6rIvbuOfz2wLwIl5x7mraVO8xsOVfyAXplh66vwJRGCC6r/JiW3mf03cjobH6
	xk4Qdasug70m3reDcQ6bw+KhA=
X-Received: by 2002:a17:90b:4fc5:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3b86f85829fmr5238103a91.67.1796873218719;
        Wed, 09 Dec 2026 19:26:58 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f1e39sm771360a91.0.2026.12.09.19.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:26:58 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v3 0/2] watchdog: ath79: convert to the watchdog core
Date: Wed,  9 Dec 2026 19:26:51 -0800
Message-ID: <20261210032653.175241-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch 1 makes the driver depend on OF, which it always needed, and lets
it build with COMPILE_TEST on all architectures, not just ARM.

Patch 2 converts the driver from its own miscdevice to the watchdog
core. Besides dropping the open-coded ioctl and open/release handling,
this removes the global state that left a stale register pointer behind
after a failed probe or an unbind, so deferred probing and rebinding
work.

Tested on a TP-Link Archer C7 v2 (QCA9558) RAM-booting linux-next with
the driver built as a module: magic close, close without magic (board
reset and WDIOF_CARDRESET on the next boot), a timeout beyond the 107 s
hardware limit, a watchdog left running by the bootloader, rmmod/insmod,
and the nowayout and timeout module parameters. Details are in the
patch 2 changelog.

Patch 2 was written with the help of an AI coding assistant (Claude);
I reviewed it and ran the hardware tests above.

Changes in v3:
- patch 2 rewritten:
  - set max_hw_heartbeat_ms instead of max_timeout, so the core pings
    the hardware for timeouts beyond the counter's range. This also
    removes the v2 overflow of freq * timeout when the 15 s default
    exceeded the hardware limit
  - drop get_timeleft(): with the core pinging on the driver's behalf,
    the TIMER register no longer reflects the time left
  - detect a watchdog left running by the bootloader and set
    WDOG_HW_RUNNING
  - timeout module parameter is now unsigned and defaults to 0, so the
    "timeout-sec" DT property is honoured; the default stays 15 s
  - drop unused includes and pr_fmt
  - changelog lists the hardware tests
- drop the Assisted-by tag, see above

Changes in v2:
- fix the patch 1 changelog: OF is a dependency, not selected
- keep WDIOF_MAGICCLOSE, set the watchdog_device parent

v2: https://lore.kernel.org/all/20260524015042.175271-1-rosenp@gmail.com/
v1: https://lore.kernel.org/all/20260522232553.44748-1-rosenp@gmail.com/

Rosen Penev (2):
  watchdog: ath79_wdt: select OF and COMPILE_TEST
  watchdog: ath79_wdt: convert to the watchdog core

 drivers/watchdog/Kconfig     |   4 +-
 drivers/watchdog/ath79_wdt.c | 282 ++++++++++-------------------------
 2 files changed, 85 insertions(+), 201 deletions(-)

-- 
2.56.1

