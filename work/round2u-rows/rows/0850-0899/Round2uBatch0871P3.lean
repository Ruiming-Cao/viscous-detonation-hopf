import Round2uBatch0871Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0871G144 : Budget r0871Packed 871 r0871Den 2304 16 1 := by decide +kernel
private theorem r0871G145 : Budget r0871Packed 871 r0871Den 2320 16 1 := by decide +kernel
private theorem r0871G146 : Budget r0871Packed 871 r0871Den 2336 16 1 := by decide +kernel
private theorem r0871G147 : Budget r0871Packed 871 r0871Den 2352 16 1 := by decide +kernel
private theorem r0871G148 : Budget r0871Packed 871 r0871Den 2368 16 1 := by decide +kernel
private theorem r0871G149 : Budget r0871Packed 871 r0871Den 2384 16 1 := by decide +kernel
private theorem r0871G150 : Budget r0871Packed 871 r0871Den 2400 16 1 := by decide +kernel
private theorem r0871G151 : Budget r0871Packed 871 r0871Den 2416 16 1 := by decide +kernel
private theorem r0871G152 : Budget r0871Packed 871 r0871Den 2432 16 1 := by decide +kernel
private theorem r0871G153 : Budget r0871Packed 871 r0871Den 2448 16 1 := by decide +kernel
private theorem r0871G154 : Budget r0871Packed 871 r0871Den 2464 16 1 := by decide +kernel
private theorem r0871G155 : Budget r0871Packed 871 r0871Den 2480 16 1 := by decide +kernel
private theorem r0871G156 : Budget r0871Packed 871 r0871Den 2496 16 1 := by decide +kernel
private theorem r0871G157 : Budget r0871Packed 871 r0871Den 2512 16 1 := by decide +kernel
private theorem r0871G158 : Budget r0871Packed 871 r0871Den 2528 16 1 := by decide +kernel
private theorem r0871G159 : Budget r0871Packed 871 r0871Den 2544 16 1 := by decide +kernel
private theorem r0871G160 : Budget r0871Packed 871 r0871Den 2560 16 1 := by decide +kernel
private theorem r0871G161 : Budget r0871Packed 871 r0871Den 2576 16 1 := by decide +kernel
private theorem r0871G162 : Budget r0871Packed 871 r0871Den 2592 16 1 := by decide +kernel
private theorem r0871G163 : Budget r0871Packed 871 r0871Den 2608 16 1 := by decide +kernel
private theorem r0871G164 : Budget r0871Packed 871 r0871Den 2624 16 1 := by decide +kernel
private theorem r0871G165 : Budget r0871Packed 871 r0871Den 2640 16 1 := by decide +kernel
private theorem r0871G166 : Budget r0871Packed 871 r0871Den 2656 16 1 := by decide +kernel
private theorem r0871G167 : Budget r0871Packed 871 r0871Den 2672 16 1 := by decide +kernel
private theorem r0871G168 : Budget r0871Packed 871 r0871Den 2688 16 1 := by decide +kernel
private theorem r0871G169 : Budget r0871Packed 871 r0871Den 2704 4 0 := by decide +kernel
private theorem r0871S2304N32 : Budget r0871Packed 871 r0871Den 2304 32 2 := @join r0871Packed 871 r0871Den 2304 16 16 1 1 r0871G144 r0871G145
private theorem r0871S2336N32 : Budget r0871Packed 871 r0871Den 2336 32 2 := @join r0871Packed 871 r0871Den 2336 16 16 1 1 r0871G146 r0871G147
private theorem r0871S2368N32 : Budget r0871Packed 871 r0871Den 2368 32 2 := @join r0871Packed 871 r0871Den 2368 16 16 1 1 r0871G148 r0871G149
private theorem r0871S2400N32 : Budget r0871Packed 871 r0871Den 2400 32 2 := @join r0871Packed 871 r0871Den 2400 16 16 1 1 r0871G150 r0871G151
private theorem r0871S2432N32 : Budget r0871Packed 871 r0871Den 2432 32 2 := @join r0871Packed 871 r0871Den 2432 16 16 1 1 r0871G152 r0871G153
private theorem r0871S2464N32 : Budget r0871Packed 871 r0871Den 2464 32 2 := @join r0871Packed 871 r0871Den 2464 16 16 1 1 r0871G154 r0871G155
private theorem r0871S2496N32 : Budget r0871Packed 871 r0871Den 2496 32 2 := @join r0871Packed 871 r0871Den 2496 16 16 1 1 r0871G156 r0871G157
private theorem r0871S2528N32 : Budget r0871Packed 871 r0871Den 2528 32 2 := @join r0871Packed 871 r0871Den 2528 16 16 1 1 r0871G158 r0871G159
private theorem r0871S2560N32 : Budget r0871Packed 871 r0871Den 2560 32 2 := @join r0871Packed 871 r0871Den 2560 16 16 1 1 r0871G160 r0871G161
private theorem r0871S2592N32 : Budget r0871Packed 871 r0871Den 2592 32 2 := @join r0871Packed 871 r0871Den 2592 16 16 1 1 r0871G162 r0871G163
private theorem r0871S2624N32 : Budget r0871Packed 871 r0871Den 2624 32 2 := @join r0871Packed 871 r0871Den 2624 16 16 1 1 r0871G164 r0871G165
private theorem r0871S2656N32 : Budget r0871Packed 871 r0871Den 2656 32 2 := @join r0871Packed 871 r0871Den 2656 16 16 1 1 r0871G166 r0871G167
private theorem r0871S2688N20 : Budget r0871Packed 871 r0871Den 2688 20 1 := @join r0871Packed 871 r0871Den 2688 16 4 1 0 r0871G168 r0871G169
private theorem r0871S2304N64 : Budget r0871Packed 871 r0871Den 2304 64 4 := @join r0871Packed 871 r0871Den 2304 32 32 2 2 r0871S2304N32 r0871S2336N32
private theorem r0871S2368N64 : Budget r0871Packed 871 r0871Den 2368 64 4 := @join r0871Packed 871 r0871Den 2368 32 32 2 2 r0871S2368N32 r0871S2400N32
private theorem r0871S2432N64 : Budget r0871Packed 871 r0871Den 2432 64 4 := @join r0871Packed 871 r0871Den 2432 32 32 2 2 r0871S2432N32 r0871S2464N32
private theorem r0871S2496N64 : Budget r0871Packed 871 r0871Den 2496 64 4 := @join r0871Packed 871 r0871Den 2496 32 32 2 2 r0871S2496N32 r0871S2528N32
private theorem r0871S2560N64 : Budget r0871Packed 871 r0871Den 2560 64 4 := @join r0871Packed 871 r0871Den 2560 32 32 2 2 r0871S2560N32 r0871S2592N32
private theorem r0871S2624N64 : Budget r0871Packed 871 r0871Den 2624 64 4 := @join r0871Packed 871 r0871Den 2624 32 32 2 2 r0871S2624N32 r0871S2656N32
private theorem r0871S2304N128 : Budget r0871Packed 871 r0871Den 2304 128 8 := @join r0871Packed 871 r0871Den 2304 64 64 4 4 r0871S2304N64 r0871S2368N64
private theorem r0871S2432N128 : Budget r0871Packed 871 r0871Den 2432 128 8 := @join r0871Packed 871 r0871Den 2432 64 64 4 4 r0871S2432N64 r0871S2496N64
private theorem r0871S2560N128 : Budget r0871Packed 871 r0871Den 2560 128 8 := @join r0871Packed 871 r0871Den 2560 64 64 4 4 r0871S2560N64 r0871S2624N64
private theorem r0871S2304N256 : Budget r0871Packed 871 r0871Den 2304 256 16 := @join r0871Packed 871 r0871Den 2304 128 128 8 8 r0871S2304N128 r0871S2432N128
private theorem r0871S2560N148 : Budget r0871Packed 871 r0871Den 2560 148 9 := @join r0871Packed 871 r0871Den 2560 128 20 8 1 r0871S2560N128 r0871S2688N20
private theorem r0871S2304N404 : Budget r0871Packed 871 r0871Den 2304 404 25 := @join r0871Packed 871 r0871Den 2304 256 148 16 9 r0871S2304N256 r0871S2560N148
theorem r0871Part3 : Budget r0871Packed 871 r0871Den 2304 404 25 := r0871S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
