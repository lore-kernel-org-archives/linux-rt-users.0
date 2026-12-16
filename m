Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444431;
	b=bnsQ0xW235tHTO+f+tYnCLfIskGJWWYh9qR3TjR8KSENRxknTMEcyr3IvxWAxrBIctHi
	 wjUnvdPyrOl8j/itpYrv0U8A1fxNbaXyg/kqK7M95RGm/VHsHRtCG+fFMOo1KYK09VPMR
	 L9gPZMmKyVSTNP0uTaEOqqPIR7jCBIVxudg1OcZXUWHBV1QewjU74Zh2bsnGB1QClqaQ1
	 t2KF3xLU6ik78mDpICyyYiylLPzStyEKo77HLEyUn50pjFMR6CL7Xwax8lWv1SpH4y3fg
	 LTBFHk1Dg0trZi41yyhNijzkmw3sMkCI+/V4HHx1cAvtDxBYPaeFbwOtWVQNbHz5fRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IlsYafJqCu3KPoXae/z4Y5orqDmcAK5ZWAYgB3UloVM=;
	b=3kx0ivr+PQc5/TwRXUlf1wmcAbex/hNm9efW/+DaSvRDdQRv7r0c+chnXo5lhnwCr4Jp
	 1sUfULB41HzwEGE0vKH9BZDfDsIU6aEePCQkvT9copJvnY9G9PhX1FQRjHyQwtBoJY/zD
	 1y79YTyml3pBwbMzgiNHi9Olll0UEZn6SNotOp8zLijAJffaYOBbZsEc0JHg7Sve7LFhu
	 AcTexTk5/KuvraRMLB7lv6EEisXV5axe5f6cLHfr2o1x+4p0MASiI4DKFXryPjjN38+S5
	 HNH/dIRT8+dBsngfbXodMZQToEanZlpu6AX9o58FsgD1MxC/51ivP5ILCRklZUbKF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJumUcjp;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A125606A68F
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A125606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJumUcjp
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921df8ee95bso20508066d6.3
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444429; x=1798049229; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IlsYafJqCu3KPoXae/z4Y5orqDmcAK5ZWAYgB3UloVM=;
        b=IJumUcjpDHdsicYEM78OPLA5PTN2ZqJ4CNs5FWV8BQt03T2L5805hg7sZ+p/Sw1PMZ
         47dmsJd0XjG6Q7CeClKF3CDc7in0z7gQsTLlwvte7kV0tdA5BeItFSeejdnp1xcIZNM0
         1pMyX8gM8Vj0fRmTyKnJ1kImRP/XWqudJi43ck9oYI8BSiECoaAMgll+YhDAM3nUDmxs
         Xzz+rxXVuIxc1PHA1f99eTKvji/rGSQjnK5jIQwZxpfrxie4N2SU91IZ+Pg/N8a7ih5Y
         Pc7l03kZ9L75n+su/8sHWv93Pe8Y0PrI9+JZjkLzkr1AhVnjyeFtFuxqjUnpqOPWKQMb
         CWTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444429; x=1798049229;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlsYafJqCu3KPoXae/z4Y5orqDmcAK5ZWAYgB3UloVM=;
        b=Pa4D/BBN/Whdd81dnvtgW0e4+Xsc0J7ew4yb6wl/RVTd519ZXPLgAoE1dPYQA32QcI
         Jlm9VdROLUiocKgrmQzUqmnn0tacZcbwg8R13Yu4miXr1r0lsoshepVDWDo6Ao+9deKL
         F3Hw9HqBLvDT74qv6t3LjdIkxNJNF0+EFwI90OYN4h/swZ+Vj31I8mCTaILvGW0HWTW4
         vNJHPJv8uFTVWXc1J/EAEfA/yK9KFb3744C/6l4mQAappyL93eisCUtWjIBePP1A8gAC
         iGl3q2TAzzKBw7mAHO1OU2YQ+2kxfBU4KDlEic+Q2VTBmG55onzeDkSZs1QP4tIQliN1
         iUYA==
X-Gm-Message-State: AB4q+uFFNX/lAzPfKjGigyN2lfz8ff35soC49PqP8ydNZzjqIvx6C2G1
	407x4YA3WymoTJuo9UyOTw0Sq1E6kq2m+cFgorbdpwF2OPTOQXw1EY0eqbvrHw==
X-Gm-Gg: AZFdTZdJoqrE8kRWyxqTlJ7C7Y+5CRB1gqrMrARIUbVSXIL/wXmgRiBOMq2kvxgMWWC
	5qrXZahQ7A6rF7YyAzVOq+NcibcZk8NbMv06Cy5YBhFH2Me8A3UOv+sOMSBAw6e0txqQJXlzhSb
	LGMqdrVeBMqw19u6o6x5PfNCfWiVbXAzRsA5rj/Fi73DLlJABcx59oHu3uYeoD8GZTB+wKA6DTA
	jgpol7e+DaGP+OqNcxDH+bgakInuzOaYUlP5oR32YV46UuY807CPvVwiQLEYESl27Ci5zrVbW1N
	yZdvBt3RmxmJh0GqSv64KASBZefZahBMyVZrms56AzMwOKQzbRx2Kg+2VwcMTMr1R/qpi6NEvew
	VoJhXFzv1/DV9SP9QyqEovzegx/aofWSRvcSF3egQ4ogNQUBwvq7j6q1nm45AQGJYdazfGRq1ES
	UILk62uZSmpscLa5No6MPPb/AVl5Ndk1vgt6oMyNVAkoAroo6NwO3AdjYCZq1W+XQsJ2N451FY+
	8ooO7wufMXKDR71fAabP04xoBrz1LNAontQy6XSBO6ZXFl44iWwhzJ5slYkrkSKwmwFTFw0sYtN
	4LtlTzBNHlYf9bCarFIHeYMEISqZs+sHBgBEhErrA1ohCVip86Kp19iC9L12mM3xV+jtC47zr7u
	mCO3oMWhn7PKkno69RrJdm38k8b5qFIiT64iBkGRw3x96sw==
X-Received: by 2002:ad4:5ec5:0:b0:921:420e:aa1a with SMTP id 6a1803df08f44-92436804b9amr54595856d6.33.1797444429489;
        Wed, 16 Dec 2026 10:07:09 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:09 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 2/8] python-linux-procfs: Remove the stale MANIFEST file
Date: Wed, 16 Dec 2026 13:06:46 -0500
Message-ID: <20261216180652.68092-2-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-3-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-3-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:05:58 -0500, Luke Yang wrote:
> python-linux-procfs: Remove the stale MANIFEST file

Signed-off-by: John Kacur <jkacur@redhat.com>
