import Round2uBatch2221Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2221G144 : Budget r2221Packed 2221 r2221Den 2304 16 2 := by decide +kernel
private theorem r2221G145 : Budget r2221Packed 2221 r2221Den 2320 16 2 := by decide +kernel
private theorem r2221G146 : Budget r2221Packed 2221 r2221Den 2336 16 2 := by decide +kernel
private theorem r2221G147 : Budget r2221Packed 2221 r2221Den 2352 16 1 := by decide +kernel
private theorem r2221G148 : Budget r2221Packed 2221 r2221Den 2368 16 1 := by decide +kernel
private theorem r2221G149 : Budget r2221Packed 2221 r2221Den 2384 16 1 := by decide +kernel
private theorem r2221G150 : Budget r2221Packed 2221 r2221Den 2400 16 1 := by decide +kernel
private theorem r2221G151 : Budget r2221Packed 2221 r2221Den 2416 16 1 := by decide +kernel
private theorem r2221G152 : Budget r2221Packed 2221 r2221Den 2432 16 1 := by decide +kernel
private theorem r2221G153 : Budget r2221Packed 2221 r2221Den 2448 16 1 := by decide +kernel
private theorem r2221G154 : Budget r2221Packed 2221 r2221Den 2464 16 1 := by decide +kernel
private theorem r2221G155 : Budget r2221Packed 2221 r2221Den 2480 16 1 := by decide +kernel
private theorem r2221G156 : Budget r2221Packed 2221 r2221Den 2496 16 1 := by decide +kernel
private theorem r2221G157 : Budget r2221Packed 2221 r2221Den 2512 16 1 := by decide +kernel
private theorem r2221G158 : Budget r2221Packed 2221 r2221Den 2528 16 1 := by decide +kernel
private theorem r2221G159 : Budget r2221Packed 2221 r2221Den 2544 16 1 := by decide +kernel
private theorem r2221G160 : Budget r2221Packed 2221 r2221Den 2560 16 1 := by decide +kernel
private theorem r2221G161 : Budget r2221Packed 2221 r2221Den 2576 16 1 := by decide +kernel
private theorem r2221G162 : Budget r2221Packed 2221 r2221Den 2592 16 1 := by decide +kernel
private theorem r2221G163 : Budget r2221Packed 2221 r2221Den 2608 16 1 := by decide +kernel
private theorem r2221G164 : Budget r2221Packed 2221 r2221Den 2624 16 2 := by decide +kernel
private theorem r2221G165 : Budget r2221Packed 2221 r2221Den 2640 16 2 := by decide +kernel
private theorem r2221G166 : Budget r2221Packed 2221 r2221Den 2656 16 2 := by decide +kernel
private theorem r2221G167 : Budget r2221Packed 2221 r2221Den 2672 16 2 := by decide +kernel
private theorem r2221G168 : Budget r2221Packed 2221 r2221Den 2688 16 1 := by decide +kernel
private theorem r2221G169 : Budget r2221Packed 2221 r2221Den 2704 4 0 := by decide +kernel
private theorem r2221S2304N32 : Budget r2221Packed 2221 r2221Den 2304 32 4 := @join r2221Packed 2221 r2221Den 2304 16 16 2 2 r2221G144 r2221G145
private theorem r2221S2336N32 : Budget r2221Packed 2221 r2221Den 2336 32 3 := @join r2221Packed 2221 r2221Den 2336 16 16 2 1 r2221G146 r2221G147
private theorem r2221S2368N32 : Budget r2221Packed 2221 r2221Den 2368 32 2 := @join r2221Packed 2221 r2221Den 2368 16 16 1 1 r2221G148 r2221G149
private theorem r2221S2400N32 : Budget r2221Packed 2221 r2221Den 2400 32 2 := @join r2221Packed 2221 r2221Den 2400 16 16 1 1 r2221G150 r2221G151
private theorem r2221S2432N32 : Budget r2221Packed 2221 r2221Den 2432 32 2 := @join r2221Packed 2221 r2221Den 2432 16 16 1 1 r2221G152 r2221G153
private theorem r2221S2464N32 : Budget r2221Packed 2221 r2221Den 2464 32 2 := @join r2221Packed 2221 r2221Den 2464 16 16 1 1 r2221G154 r2221G155
private theorem r2221S2496N32 : Budget r2221Packed 2221 r2221Den 2496 32 2 := @join r2221Packed 2221 r2221Den 2496 16 16 1 1 r2221G156 r2221G157
private theorem r2221S2528N32 : Budget r2221Packed 2221 r2221Den 2528 32 2 := @join r2221Packed 2221 r2221Den 2528 16 16 1 1 r2221G158 r2221G159
private theorem r2221S2560N32 : Budget r2221Packed 2221 r2221Den 2560 32 2 := @join r2221Packed 2221 r2221Den 2560 16 16 1 1 r2221G160 r2221G161
private theorem r2221S2592N32 : Budget r2221Packed 2221 r2221Den 2592 32 2 := @join r2221Packed 2221 r2221Den 2592 16 16 1 1 r2221G162 r2221G163
private theorem r2221S2624N32 : Budget r2221Packed 2221 r2221Den 2624 32 4 := @join r2221Packed 2221 r2221Den 2624 16 16 2 2 r2221G164 r2221G165
private theorem r2221S2656N32 : Budget r2221Packed 2221 r2221Den 2656 32 4 := @join r2221Packed 2221 r2221Den 2656 16 16 2 2 r2221G166 r2221G167
private theorem r2221S2688N20 : Budget r2221Packed 2221 r2221Den 2688 20 1 := @join r2221Packed 2221 r2221Den 2688 16 4 1 0 r2221G168 r2221G169
private theorem r2221S2304N64 : Budget r2221Packed 2221 r2221Den 2304 64 7 := @join r2221Packed 2221 r2221Den 2304 32 32 4 3 r2221S2304N32 r2221S2336N32
private theorem r2221S2368N64 : Budget r2221Packed 2221 r2221Den 2368 64 4 := @join r2221Packed 2221 r2221Den 2368 32 32 2 2 r2221S2368N32 r2221S2400N32
private theorem r2221S2432N64 : Budget r2221Packed 2221 r2221Den 2432 64 4 := @join r2221Packed 2221 r2221Den 2432 32 32 2 2 r2221S2432N32 r2221S2464N32
private theorem r2221S2496N64 : Budget r2221Packed 2221 r2221Den 2496 64 4 := @join r2221Packed 2221 r2221Den 2496 32 32 2 2 r2221S2496N32 r2221S2528N32
private theorem r2221S2560N64 : Budget r2221Packed 2221 r2221Den 2560 64 4 := @join r2221Packed 2221 r2221Den 2560 32 32 2 2 r2221S2560N32 r2221S2592N32
private theorem r2221S2624N64 : Budget r2221Packed 2221 r2221Den 2624 64 8 := @join r2221Packed 2221 r2221Den 2624 32 32 4 4 r2221S2624N32 r2221S2656N32
private theorem r2221S2304N128 : Budget r2221Packed 2221 r2221Den 2304 128 11 := @join r2221Packed 2221 r2221Den 2304 64 64 7 4 r2221S2304N64 r2221S2368N64
private theorem r2221S2432N128 : Budget r2221Packed 2221 r2221Den 2432 128 8 := @join r2221Packed 2221 r2221Den 2432 64 64 4 4 r2221S2432N64 r2221S2496N64
private theorem r2221S2560N128 : Budget r2221Packed 2221 r2221Den 2560 128 12 := @join r2221Packed 2221 r2221Den 2560 64 64 4 8 r2221S2560N64 r2221S2624N64
private theorem r2221S2304N256 : Budget r2221Packed 2221 r2221Den 2304 256 19 := @join r2221Packed 2221 r2221Den 2304 128 128 11 8 r2221S2304N128 r2221S2432N128
private theorem r2221S2560N148 : Budget r2221Packed 2221 r2221Den 2560 148 13 := @join r2221Packed 2221 r2221Den 2560 128 20 12 1 r2221S2560N128 r2221S2688N20
private theorem r2221S2304N404 : Budget r2221Packed 2221 r2221Den 2304 404 32 := @join r2221Packed 2221 r2221Den 2304 256 148 19 13 r2221S2304N256 r2221S2560N148
theorem r2221Part3 : Budget r2221Packed 2221 r2221Den 2304 404 32 := r2221S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
