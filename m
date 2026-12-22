Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983926;
	b=BSgBUFry3QNQy5jpKsp5glDuhkCMiKSmyKCZkCHxrpOnCFK494ka8MB2Pq5zrhICCxQx
	 04YeEGgYmGl5SzNPPN3PGLEqSzW0r2izc6tKcaOSXDoF6/hAwjBgKfGp0NlPAc/KKh0Xz
	 XSrEmV1j1l0OqdEwIuWDCLx2+BrIpbPQHsQhmfwHbfaegv59cq+0cl05Yso23Z4adFLW7
	 L00Mb/m/iWGoa5x90l59ISfanceJnHdFMS+3fnyoHh91hHnBOaWoj6zE9KZjhIHQaAsC/
	 6axsyKUnat1pHWFVLaJ7L5MqXHIpWnHdetRcdjOQuNKbd7K5bcVarSgDESWZwSBR/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983926;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=;
	b=tNYS3UAWe2fxbrI7iLcvjHdpO7WoNiCNQEaLW709U3RPlYBetR2GSmd5Qh1f5XAG9LSN
	 eNg0/kzw+9t+4uSnYvEkwCyyk+dp8Q42iCdAPf8LsP8CC8av5cwgkPzxsexoWAbEGARyH
	 2QIcTTcnc4/oe1req3zacXz/DTpVLfCCJW7qubNe8g54AX4X+ZOrY28BT5phX620pdSno
	 aUiWf+PRmHwUAcM0dDl9zqc51/GSf8d8gizgJajMs0EXKLn1lZNi+PzHuP7e8ICbkFtCC
	 dKcIaoK7dMAgTEQn40jxFRkDCwfkTBlh/AY/YWvNcPlxWgDxmv5IvVhoLMjn/1pJ/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2c6sKL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD43606A31A;
	Tue, 22 Dec 2026 23:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2c6sKL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85781F000DA;
	Tue, 22 Dec 2026 23:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983926;
	bh=55WQiqtCi3feAz0vTLDhjm2zyYCKluZHyv8IOLWRlcY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X2c6sKL5Xrl19Jg57rcoB9hSTp6Qu/HsdqQrRWYzz9j+0lXLGRcm2ZRwARGB22L2N
	 2tctdziWlg9U1Suf8SBJk9OdlkLle3vAeND4QICnhQ5zIzVOZPv8oLcM+Fs3OrCFUc
	 U+65NinMOI1Apyk5Sy1ZtUzzmUYl2XYmSyXYBWSjn5ZNELdUwe90WLUhJISlH+3xQn
	 NWYucAE9225tEX72x0/c78Aqj5pCkC25XcK3ywWc1618tW/y0IlU0X3pK/U5k3UZmF
	 p6hI6R8vd2P2xg1YMScP1w6dQkEwbZlOh8NaXlMq+xUdnkAGXL+EsLOqezKBuBsdhV
	 1pX02vFgEcw0w==
Message-ID: <6116a2c7-3ca8-4bf2-a763-2074f5fdb40e@kernel.org>
Date: Wed, 23 Dec 2026 08:58:43 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
To: Lee Jones <lee@kernel.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Niklas Cassel <cassel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Alexandre Torgue <alexandre.torgue@st.com>, Tejun Heo <tj@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216155845.2474435-1-lee@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216155845.2474435-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 00:58, Lee Jones wrote:
> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
> ahci_platform_suspend_host() succeeds, the error is returned without
> deasserting the power-down reset control or resuming the host.  Because
> syscfg_reset_program_hw() writes the power-down bit before polling the
> acknowledge bit and does not clear it on timeout, resuming the host
> without deasserting drv_data->pwr would leave the controller powered
> down and unusable.
> 
> Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
> fails.  If deassertion succeeds, reconfigure the OOB register (as
> st_ahci_resume() does) and call ahci_platform_resume_host(); if
> deassertion fails, log the error and return without accessing MMIO on
> a powered-down controller.
> 
> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
> Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to for-7.5-fixes. Thanks!

-- 
Damien Le Moal
Western Digital Research
