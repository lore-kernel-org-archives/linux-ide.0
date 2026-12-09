Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837200;
	b=5MfLYbrPYMHgEet+omjdb/fffTrUCMSP2LbamfchxFZRapQ/mqBO0Dl85XX/XfsM/huy
	 WmPupRfcPc7FNM9s1BnNgpI0YEGqC6TXH4wLPMtxmpUAeR0fc1VicmY6YIMB2dw87cBUq
	 uzFuud6J+V9zYTdkonImN4Ir6fMvpdgz92DCZRfZMuMAJWWpiIWGIQAxRO8Nqe/7LZeIu
	 OEmFfbh2wC1LFpBu/vPmg97py7z5kSk4XWqTFbVD17a5OgWPnnNLvhoHB8zB4JQVYrWiA
	 8wv0H6yOT3TJjnYLnkAkCmynOzrNn4rLF6hJSEqFnPAajSAEkn+g99TYC8JZUW/tDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837200;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fAHCzecL7hhlX4O6oPpJQWFZFdve+AbRzenOrU/AHAo=;
	b=RQX9rw+nluEuOcpfdgUYPV7vrx9noCb3MUwRsL0895GmBjyBpePvKPKkWX/oxKiH0IXQ
	 B08/GkLjl4ryeDb9VtP5bhePJixxsfHSophYXIEtgDjv/UnE1v0bc1eXIpQ7YS4LUKswx
	 I+dcLsB6wqqWXToQo8P2p8DIsGIiHnLTf/9iWMOiMnCAkw/lh1U71ryUmUZ+qlTKdRUK9
	 ZfAPF15sB2u3e8k5Jfb2RdmaP1BGfa6y6uDP80WTZTPko88h4keQuADDqEVJPYkhwGfnW
	 DcWNrx45HByEJ3VAUpAuW3zocHla7JYSE3bfSQ6qSHPsjgQT2UmpEZ24nMUt5VJjM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqYJFU+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA86606A32D
	for <linux-ide@vger.kernel.org>; Wed,  9 Dec 2026 17:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqYJFU+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6131F00936;
	Wed,  9 Dec 2026 17:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837200;
	bh=fAHCzecL7hhlX4O6oPpJQWFZFdve+AbRzenOrU/AHAo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XqYJFU+wRId2a8dJhOxID2PNI0oY/xttejIWDvqKuSj+naR20n6vblYg127UJWls7
	 r7FVqOUP6PsQzhRf8GDywVhAKNxwdupTFCuSBpBtVLuktKBv9K5stw3crYGwPmt2BP
	 vOyoV/ezbIQp1ioE0nAn9bdqpQ1cBZns1LRBpeM0lW0pTFjn7BK+AlSshHPXymYuVj
	 MP49pjBSzTLXlFlHBnXbiFM+L5HsUe/GVLAjXAL9y6Lyz1x9CAw19zgkM7536X2qla
	 oumj6GOEXhxuIv4rAruiDxPY7+X5SmlkaO/8+fV7aPptjtN5349CFipIHIvz/G77dh
	 uxsJODdE0IpFQ==
From: Niklas Cassel <cassel@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>, 
 Dmitry Antipov <dmantipov@yandex.ru>
Cc: linux-ide@vger.kernel.org
In-Reply-To: <20261209063805.521262-1-dmantipov@yandex.ru>
References: <20261209063805.521262-1-dmantipov@yandex.ru>
Subject: Re: [PATCH] ata: use memcpy_and_pad() where appropriate
Message-Id: <179683719978.3848657.12892288286347337118.b4-ty@kernel.org>
Date: Wed, 09 Dec 2026 18:26:39 +0100
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Wed, 09 Dec 2026 09:38:05 +0300, Dmitry Antipov wrote:
> Prefer memcpy_and_pad() over memset()/memcpy() to simplify
> acard_ahci_qc_prep(), ahci_qc_prep(), atapi_xlat(),
> sata_fsl_qc_prep() and sil24_qc_prep().
> 
> 

Applied to libata/linux.git (for-7.5), thanks!

[1/1] ata: use memcpy_and_pad() where appropriate
      https://git.kernel.org/libata/linux/c/13c89480

Kind regards,
Niklas

